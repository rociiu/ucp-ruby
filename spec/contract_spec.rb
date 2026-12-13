# frozen_string_literal: true

RSpec.describe "SDK contracts" do
  Dir["spec/fixtures/*.json"].each do |path|
    JSON.parse(File.read(path)).each do |name, payload|
      it "preserves #{path} #{name}" do
        klass = UCP::Models.const_get(name, false)
        model = klass.from_h(payload)
        expect(UCP::Validation.validate(model, schema: name).errors).to be_empty
        expect(JSON.parse(model.to_json)).to eq(payload)
        expect(klass.from_json(model.to_json)).to eq(model)
        invalid = payload.merge(payload.keys.first => nil)
        expect(UCP::Validation.validate(invalid, schema: name)).not_to be_valid
      end
    end
  end

  it "matches every model to the registry and exercises declared readers" do
    UCP::Specification.manifest.fetch("schemas").each do |name|
      klass = UCP::Models.const_get(name, false)
      next unless klass < UCP::Model

      model = klass.new
      klass::FIELDS.each_key { |reader| expect(model.public_send(reader)).to be_nil }
    end
  end
end

RSpec.describe "Composed components" do
  it "validates media alternatives and rejects an empty envelope" do
    media = JSON.parse(File.read("spec/fixtures/python.json")).fetch("MediaImage")
    expect(UCP::Validation.validate(media, schema: "Media")).to be_valid
    expect(UCP::Models::Media.new(media).value).to eq(media)
    expect(UCP::Validation.validate({}, schema: "Media")).not_to be_valid
    expect(UCP::Validation.validate({}, schema: "A2aMessage")).not_to be_valid
  end

  it "separates structural profile checks from protocol support" do
    profile = UCP::Models::ProfileBusinessSchema.new(
      ucp: { version: "2000-01-01", services: {}, payment_handlers: {} }
    )
    expect(UCP::Validation.validate(profile, schema: "ProfileBusinessSchema")).to be_valid
    expect { UCP::Specification.check!(profile.ucp.version) }.to raise_error(UCP::UnsupportedVersionError)
  end
end
