# frozen_string_literal: true

RSpec.describe TinValid::SwedenTin do
  describe "#valid?" do
    valid_values = [
      ["640883-3231", nil, nil],
      ["199109141086", nil, nil],
      ["040731-1372", nil, nil],
      ["640823-3234", nil, nil],
      ["640823-3234", nil, Date.new(1964, 8, 23)],
      ["969805-1233", "company", nil],
    ]

    invalid_values = [
      ["640883-3239", nil, nil],
      ["640823-3239", nil, nil],
      ["640823-3234", "individual", Date.new(1964, 8, 29)],
      ["969805-1233", "individual", nil],
      ["000000-0000", nil, nil],
      ["123456-7890", nil, nil],
      [nil, nil],
      ["", nil],
    ]

    valid_values.each do |(tin, kind, birth_date)|
      context(
        "with valid #{tin.inspect}, kind #{kind.inspect}, " \
        "and birth date #{birth_date.inspect}",
      ) do
        it do
          expect(described_class.new(tin:, kind:, birth_date:).valid?)
            .to be(true)
        end
      end
    end

    invalid_values.each do |(tin, kind, birth_date)|
      context(
        "with invalid #{tin.inspect}, kind #{kind.inspect}, " \
        "and birth date #{birth_date.inspect}",
      ) do
        it do
          expect(described_class.new(tin:, kind:, birth_date:).valid?)
            .to be(false)
        end
      end
    end
  end
end
