# frozen_string_literal: true

require "json"
require "open3"
require "date"

version = ARGV.fetch(0)
abort "Expected YYYY-MM-DD" unless Date.iso8601(version).iso8601 == version
lock = JSON.parse(File.read("ucp-lock.json"))
tag = "v#{version}"
ref = "refs/tags/#{tag}"
output, status = Open3.capture2("git", "ls-remote", "--tags", lock.fetch("repository"), ref, "#{ref}^{}")
abort "Cannot resolve release" unless status.success?
refs = output.lines.to_h { |line| line.split.reverse }
sha = refs.fetch("#{ref}^{}") { refs.fetch(ref) }
exit if version == lock.fetch("version") && lock["ucp_ref"]
abort "Tag moved" if version == lock.fetch("version") && sha != lock.fetch("ucp_sha")
lock.delete("ucp_ref")
lock.merge!("tag" => tag, "ucp_sha" => sha, "version" => version)
File.write("ucp-lock.json", JSON.pretty_generate(lock) << "\n")
file = "lib/ucp/version.rb"
File.write(file,
           File.read(file).sub(/\d{8}\.[^"]+/, "#{version.delete('-')}.0.0.pre.1").sub(/\d{4}-\d\d-\d\d/, version))
