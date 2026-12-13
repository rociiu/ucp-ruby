# frozen_string_literal: true

RSpec.describe "Official SDK examples" do
  Dir["spec/fixtures/contracts/*.json"].each do |file|
    JSON.parse(File.read(file)).each do |name, example|
      it "checks #{File.basename(file)} #{name}" do
        schema, valid, payload = example.fetch_values("schema", "valid", "payload")
        model = UCP::Models.const_get(schema, false).from_json(JSON.generate(payload))
        expect(JSON.parse(model.to_json)).to eq(payload)
        expect(UCP::Validation.validate(model, schema: schema).valid?).to eq(valid)
      end
    end
  end
end
