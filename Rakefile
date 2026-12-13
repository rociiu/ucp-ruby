# frozen_string_literal: true

require "rspec/core/rake_task"
require "digest"
require "fileutils"
require_relative "tools/generator"
require_relative "lib/ucp/version"

RSpec::Core::RakeTask.new(:spec)
task default: :spec
task(:lint) { sh "rubocop" }
task(:types) { sh "rbs -I sig validate" }
task build: "schemas:verify" do
  mkdir_p "pkg"
  sh "gem", "build", "ucp-ruby.gemspec", "--output", "pkg/ucp-ruby-#{UCP::VERSION}.gem"
end

namespace :schemas do
  lock = JSON.parse(File.read("ucp-lock.json"))
  artifact = "schemas/openapi.json"

  def checkout(dir, remote, sha)
    abort "Expected immutable revision" unless /\A[0-9a-f]{40}\z/.match?(sha)
    sh "git", "init", "-q", dir unless File.directory?("#{dir}/.git")
    Dir.chdir(dir) do
      abort "Dirty source" unless `git status --porcelain --untracked-files=normal`.empty?
      unless `git rev-parse --verify HEAD 2>/dev/null`.strip == sha
        sh "git", "fetch", "--depth=1", remote, sha
        sh "git", "checkout", "--detach", sha
      end
    end
  end

  task :sync do
    checkout("tmp/stable", lock.fetch("repository"), lock.fetch("ucp_sha"))
    checkout("tmp/ucp-schema", lock.fetch("compiler"), lock.fetch("compiler_sha"))
  end

  task compile: :sync do
    Dir.chdir("tmp/ucp-schema") { sh "cargo build --locked --no-default-features" }
    bin = "tmp/ucp-schema/target/debug/ucp-schema"
    abort "Compiler mismatch" unless `#{bin} --version`.split.last == lock.fetch("ucp_schema_version")
    sh bin, lock.fetch("mode"), "--schema-dir", "tmp/stable/#{lock.fetch('schema_dir')}",
       "--vertical", lock.fetch("vertical"), "--output", artifact
  end

  %i[generate verify].each do |action|
    task action do
      abort "Version mismatch" unless lock.fetch("version") == UCP::SPEC_VERSION &&
                                      UCP::VERSION.start_with?("#{UCP::SPEC_VERSION.delete('-')}.")
      files = Generator.new(JSON.parse(File.read(artifact)), UCP::SPEC_VERSION).files
      checksums = files.merge(artifact => File.binread(artifact)).transform_values { |s| Digest::SHA256.hexdigest(s) }
      if action == :generate
        files.each { |file, source| File.write(file, source) }
        File.write("ucp-lock.json", "#{JSON.pretty_generate(lock.merge('sha256' => checksums))}\n")
      else
        abort "Checksum drift" unless checksums == JSON.parse(File.read("ucp-lock.json")).fetch("sha256")
        files.each { |file, source| abort "Stale #{file}" unless File.read(file) == source }
      end
    end
  end
end
