# frozen_string_literal: true

module UCP
  module Negotiation
    Result = Data.define(:capabilities, :services, :payment_handlers) do
      def extensions
        capabilities.select { |_, entry| entry.key?("extends") }
      end

      def inspect
        "#<UCP::Negotiation::Result capabilities=#{capabilities.size}>"
      end
    end

    module_function

    def resolve(platform:, business:, requirements: {})
      client, server = [platform, business].map do |profile|
        ucp = Wire.copy(profile).fetch("ucp")
        Specification.check!(ucp.fetch("version"))
        ucp
      end
      selected = common(client, server, "capabilities").transform_values do |entries|
        entries.max_by { |entry| entry.fetch("version") }
      end
      prune(selected, Wire.copy(requirements))
      Result.new(selected, common(client, server, "services"), common(client, server, "payment_handlers"))
    end

    def common(client, server, field)
      offered = client.fetch(field, {})
      server.fetch(field, {}).each_with_object({}) do |(name, entries), result|
        matches = entries.select do |entry|
          offered.fetch(name, []).any? do |other|
            entry.fetch("version") == other.fetch("version") &&
              (field != "services" || entry.fetch("transport") == other.fetch("transport"))
          end
        end
        result[name] = matches unless matches.empty?
      end
    end

    def prune(selected, requirements)
      loop do
        removed = selected.reject! do |name, entry|
          parents = Array(entry["extends"])
          (parents.any? && !parents.intersect?(selected.keys)) ||
            !compatible?(requirements.fetch(name, {}), selected)
        end
        break unless removed
      end
    end

    def compatible?(requires, selected)
      return false unless within?(SPEC_VERSION, requires["protocol"])

      requires.fetch("capabilities", {}).all? do |name, range|
        within?(selected.dig(name, "version"), range)
      end
    end

    def within?(version, range)
      !range || (version && version >= range.fetch("min") && version <= range.fetch("max", version))
    end
  end
end
