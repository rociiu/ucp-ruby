# frozen_string_literal: true

require "uri"

module UCP
  class Discovery
    class Cache
      def initialize(limit: 128)
        raise ConfigurationError unless limit.positive?

        @limit = limit
        @entries = {}
        @mutex = Mutex.new
      end

      def [](key)
        @mutex.synchronize { @entries[key] }
      end

      def []=(key, entry)
        @mutex.synchronize do
          @entries.delete(key)
          @entries.shift if entry && @entries.size >= @limit
          @entries[key] = entry if entry
        end
      end
    end

    Entry = Data.define(:profile, :expires, :validators, :cache_control)
    TYPES = { business: "ProfileBusinessSchema", platform: "ProfilePlatformSchema" }.freeze

    def initialize(http: HTTP.new, cache: Cache.new, ttl: 60, clock: lambda {
      Process.clock_gettime(Process::CLOCK_MONOTONIC)
    })
      @http = http
      @cache = cache
      @ttl = ttl
      @clock = clock
    end

    def fetch(origin, refresh: false)
      url = URI.join(origin, "/.well-known/ucp").to_s
      profile = read(url, :business, refresh)
      return profile if profile.ucp.version == SPEC_VERSION

      leaf = profile.ucp.to_h.fetch("supported_versions", {})[SPEC_VERSION]
      raise UnsupportedVersionError unless leaf

      selected = read(leaf, :business, refresh)
      Specification.check!(selected.ucp.version)
      raise DiscoveryError if selected.ucp.to_h.key?("supported_versions")

      selected
    rescue URI::Error
      raise DiscoveryError
    end

    def platform(url)
      profile = read(url, :platform, false)
      Specification.check!(profile.ucp.version)
      profile
    end

    private

    def read(url, role, refresh)
      key = [role, url.dup.freeze].freeze
      entry = @cache[key]
      return entry.profile if !refresh && entry && @clock.call < entry.expires

      response = @http.call(method: "GET", url: url, headers: entry&.validators || {})
      profile = response.status == 304 && entry ? entry.profile : parse(response, TYPES.fetch(role))
      store(key, response.headers, profile, response.status == 304 ? entry : nil)
      profile
    rescue JSON::ParserError, ValidationError, TypeError, TransportError
      raise DiscoveryError, "Unable to retrieve a valid UCP profile"
    end

    def store(key, headers, profile, entry)
      validators = (entry&.validators || {}).dup
      validators["If-None-Match"] = headers["etag"] if headers["etag"]
      validators["If-Modified-Since"] = headers["last-modified"] if headers["last-modified"]
      control = headers.fetch("cache-control") { entry&.cache_control }.to_s.downcase.freeze
      max_age = control[/\bmax-age=(\d+)/, 1]
      ttl = max_age ? [@ttl, max_age.to_i - headers["age"].to_i].min : @ttl
      ttl = 0 if control.include?("no-cache")
      @cache[key] = unless control.include?("no-store")
                      Entry.new(profile, @clock.call + ttl, validators.freeze, control)
                    end
    end

    def parse(response, schema)
      raise DiscoveryError unless response.status == 200

      model = Models.const_get(schema, false).from_json(response.body)
      Validation.validate!(model, schema: schema)
      model
    end
  end
end
