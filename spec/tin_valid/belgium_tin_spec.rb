# frozen_string_literal: true

RSpec.describe TinValid::BelgiumTin do
  describe "#valid?" do
    valid_values = [
      ["00012511119", nil, nil],
      ["00012511148", nil, nil],
      ["12511148", nil, nil],
      ["12511148", nil, Date.new(1900, 1, 25)],
      ["00.01.25-111.48", nil, nil],
      ["00012511119", nil, Date.new(1900, 1, 25)],
      ["00012511148", nil, Date.new(2000, 1, 25)],
      ["00012511119", "individual", nil],
      ["00012511148", "individual", nil],
      ["00.01.25-111.48", "individual", nil],
      ["00012511119", "individual", Date.new(1900, 1, 25)],
      ["00012511148", "individual", Date.new(2000, 1, 25)],
      ["00012511119", "company", nil],
      ["00012511148", "company", nil],
      ["12511148", "individual", nil],
      ["12511148", "company", nil],
      ["12511148", "company", Date.new(1900, 1, 25)],
      ["00.01.25-111.48", "company", nil],
      ["00012511119", "company", Date.new(1900, 1, 25)],
      ["00012511148", "company", Date.new(2000, 1, 25)],
    ]

    invalid_values = [
      ["0001251111", "individual", nil],
      ["000125111190", "individual", nil],
      ["00012511110", "individual", nil],
      ["00012511149", "individual", nil],
      ["99888899999", "individual", nil],
      ["00012511119", "individual", Date.new(1900, 1, 26)],
      ["00012511148", "individual", Date.new(2000, 1, 26)],
      ["12511148", "individual", Date.new(1900, 1, 25)],
      ["00000000000", nil, nil],
      ["12345678901", nil, nil],
      [nil, nil, nil],
      ["", nil, nil],
    ]

    valid_values.each do |(tin, kind, birth_date)|
      context(
        "with valid #{tin.inspect}, kind #{kind}, " \
        "birth date #{birth_date.inspect}",
      ) do
        it do
          expect(described_class.new(tin:, birth_date:, kind:).valid?)
            .to be(true)
        end
      end
    end

    invalid_values.each do |(tin, kind, birth_date)|
      context(
        "with invalid #{tin.inspect}, kind #{kind}, " \
        "birth date #{birth_date.inspect}",
      ) do
        it do
          expect(described_class.new(tin:, birth_date:, kind:).valid?)
            .to be(false)
        end
      end
    end
  end
end
