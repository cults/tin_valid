# TinValid 🇪🇺

Ruby gem to validate Tax Identification Numbers (TINs) for the following European countries:

- Austria 🇦🇹
- Belgium 🇧🇪
- Bulgaria 🇧🇬
- Croatia 🇭🇷
- Cyprus 🇨🇾
- Czechia 🇨🇿
- Denmark 🇩🇰
- Estonia 🇪🇪
- Finland 🇫🇮
- France 🇫🇷
- Germany 🇩🇪
- Greece 🇬🇷
- Hungary 🇭🇺
- Ireland 🇮🇪
- Italy 🇮🇹
- Latvia 🇱🇻
- Lithuania 🇱🇹
- Luxembourg 🇱🇺
- Malta 🇲🇹
- Netherlands 🇳🇱
- Poland 🇵🇱
- Portugal 🇵🇹
- Romania 🇷🇴
- Slovakia 🇸🇰
- Slovenia 🇸🇮
- Spain 🇪🇸
- Sweden 🇸🇪
- United Kingdom 🇬🇧

See also the
[TIN check](https://ec.europa.eu/taxation_customs/tin/#/check-tin),
the
[TIN specifications](https://taxation-customs.ec.europa.eu/document/download/d416448b-e055-472d-b0e0-4ffc07a7a407_en?v=1741781900877)
(link from the
[Technical information](https://ec.europa.eu/taxation_customs/tin/#/technical-information)
page) and the
[descriptions of the structure](https://taxation-customs.ec.europa.eu/online-services/online-services-and-databases-taxation/taxpayer-identification-number-tin_en)
provided by the European Union.

## Installation

Add the gem to your application’s Gemfile by executing:

```bash
bundle add tin_valid
```

## Usage

Check a TIN by providing the country code.

Also accepts the following optional arguments:

- `birth_date`: Date
- `kind`: `"individual"` or `"company"`

```rb
TinValid::Tin.new(country_code: "fr", tin: "3023217600053").valid?
```

You can also call countries individually:

### Austria 🇦🇹 (at)

```rb
TinValid::AustriaTin.new(
  tin: "931736581",
).valid?
```

### Belgium 🇧🇪 (be)

```rb
TinValid::BelgiumTin.new(
  tin: "00012511119",
  birth_date: Date.new(1900, 1, 25), # optional
  kind: "individual", # optional, can be "individual" or "company"
).valid?
```

### Bulgaria 🇧🇬 (bg)

```rb
TinValid::BulgariaTin.new(
  tin: "7501010010",
  birth_date: Date.new(1975, 1, 1), # optional
).valid?
```

### Croatia 🇭🇷 (hr)

```rb
TinValid::CroatiaTin.new(
  tin: "94577403194",
).valid?
```

### Cyprus 🇨🇾 (cy)

```rb
TinValid::CyprusTin.new(
  tin: "00123123T",
  kind: "individual", # optional, can be "individual" or "company"
).valid?
```

### Czechia 🇨🇿 (cz)

```rb
TinValid::CzechiaTin.new(
  tin: "420901/999",
  birth_date: Date.new(1942, 9, 1), # optional
).valid?
```

### Denmark 🇩🇰 (dk)

```rb
TinValid::DenmarkTin.new(
  tin: "0101111113",
  birth_date: Date.new(1911, 1, 1), # optional
).valid?
```

### Estonia 🇪🇪 (ee)

```rb
TinValid::EstoniaTin.new(
  tin: "37102250382",
  birth_date: Date.new(1971, 2, 25), # optional
).valid?
```

### Finland 🇫🇮 (fi)

```rb
TinValid::FinlandTin.new(
  tin: "131052-308T",
  birth_date: Date.new(1952, 10, 13), # optional
).valid?
```

### France 🇫🇷 (fr)

```rb
TinValid::FranceTin.new(tin: "3023217600053").valid?
```

```rb
TinValid::FranceTin.new(tin: "732829320", kind: "company").valid?
```

```rb
TinValid::FranceTin.new(tin: "732829320").siren?
```

```rb
TinValid::FranceTin.new(tin: "73282932000074").siret?
```

### Germany 🇩🇪 (de)

```rb
TinValid::GermanyTin.new(tin: "5133081508159").valid?
```

### Greece 🇬🇷 (gr)

```rb
TinValid::GreeceTin.new(tin: "999999999").valid?
```

### Hungary 🇭🇺 (hu)

```rb
TinValid::HungaryTin.new(tin: "8071592153").valid?
```

```rb
TinValid::HungaryTin.new(tin: "25099999-2-14", kind: "company").valid?
```

```rb
TinValid::HungaryTin.new(tin: "HU25099999", kind: "company").valid?
```

### Ireland 🇮🇪 (ie)

```rb
TinValid::IrelandTin.new(tin: "1234567T").valid?
```

### Italy 🇮🇹 (it)

```rb
TinValid::ItalyTin.new(
  tin: "DMLPRY77D15H501F",
  birth_date: Date.new(1977, 4, 15), # optional
).valid?
```

### Latvia 🇱🇻 (lv)

```rb
TinValid::LatviaTin.new(
  tin: "01011012345",
  birth_date: Date.new(1910, 1, 1), # optional
).valid?
```

### Lithuania 🇱🇹 (lt)

```rb
TinValid::LithuaniaTin.new(
  tin: "10101010005",
  birth_date: Date.new(2001, 1, 1), # optional
).valid?
```

### Luxembourg 🇱🇺 (lu)

```rb
TinValid::LuxembourgTin.new(
  tin: "1893120105732",
  birth_date: Date.new(1893, 12, 1), # optional
).valid?
```

### Malta 🇲🇹 (mt)

```rb
TinValid::MaltaTin.new(tin: "1234567A").valid?
```

### Netherlands 🇳🇱 (nl)

```rb
TinValid::NetherlandsTin.new(tin: "174559434").valid?
```

### Poland 🇵🇱 (pl)

```rb
TinValid::PolandTin.new(
  tin: "02070803628",
  birth_date: Date.new(1902, 7, 8), # optional
).valid?
```

### Portugal 🇵🇹 (pt)

```rb
TinValid::PortugalTin.new(tin: "299999998").valid?
```

### Romania 🇷🇴 (ro)

```rb
TinValid::RomaniaTin.new(
  tin: "8001011234567",
  birth_date: Date.new(2000, 10, 11), # optional
).valid?
```

### Slovakia 🇸🇰 (sk)

```rb
TinValid::SlovakiaTin.new(
  tin: "7711167420",
  birth_date: Date.new(1977, 11, 16), # optional
).valid?
```

### Slovenia 🇸🇮 (si)

```rb
TinValid::SloveniaTin.new(tin: "15012557").valid?
```

### Spain 🇪🇸 (es)

```rb
TinValid::SpainTin.new(tin: "54237A").valid?
```

### Sweden 🇸🇪 (se)

```rb
TinValid::SwedenTin.new(
  tin: "640823-3234",
  kind: "individual", # optional, can be "individual" or "company"
  birth_date: Date.new(1964, 8, 23), # optional
).valid?
```

### United Kingdom 🇬🇧 (gb)

```rb
TinValid::UnitedKingdomTin.new(tin: "9234567890").valid?
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run
`bin/rspec` to run the tests. You can also run `bin/console` for an interactive
prompt that will allow you to experiment.

To install this gem onto your local machine, run `bin/rake install`.

## Release a new version

Update the version number in `version.rb`, call `bundle`, add the files using
`git add --patch` and then create a commit using:

```sh
git commit -m "v`ruby -r./lib/tin_valid/version <<< 'puts TinValid::VERSION + \" 🎉\"'`"
```

Finally, call `bin/rake release`, which will create a git tag for the version,
push git commits and the created tag, and add the `.gem` file to
[rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at
https://github.com/cults/tin_valid. This project is intended to be a safe,
welcoming space for collaboration, and contributors are expected to adhere to
the
[code of conduct](https://github.com/cults/tin_valid/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the
[MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the TinValid project's codebases, issue trackers, chat
rooms and mailing lists is expected to follow the
[code of conduct](https://github.com/cults/tin_valid/blob/main/CODE_OF_CONDUCT.md).
