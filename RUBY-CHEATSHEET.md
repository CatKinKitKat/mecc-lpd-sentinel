# Ruby cheatsheet

## Run
- `ruby file.rb`
- `bundle exec ruby file.rb`
- `ruby -c file.rb` (syntax only)
- `irb` or `bundle exec irb`
- `bundle exec rspec`
- `bundle exec rubocop`
- `./scripts/sorbet.sh` (uses global srb, falls back to bundler)

## Syntax basics
- Comments: `# ...` at line start.
- Variables: `x = 1`. Constants: `MAX = 10` (uppercase, warn on reassign).
- `nil` is absence. Only `nil` and `false` are falsey; `0`, `""`, `[]` are truthy.
- Strings: `"hi #{name}"` interpolation; `'hi #{name}'` literal.
- Symbols: `:name` (immutable label, hash keys, method names).
- Arrays: `[1, 2, 3]`. Hashes: `{ name: "Gon", age: 20 }`.
- Methods: `def greet(name); "hi #{name}"; end`. Call: `greet("Gon")`.
- Default args: `def greet(name = "anon")`. Keyword args: `def greet(name:, age: nil)`.
- Splat: `def add(*nums)`, `def opts(**kwargs)`.
- Return: last expression is returned; `return x` for early exit.
- Blocks: `[1,2].each { |n| puts n }` or `do |n| ... end`.
- Procs/lambdas: `p = ->(x) { x * 2 }`; `p.call(3)`.
- Conditions: `if`, `elsif`, `else`, `unless`, `case x when 1 then ... end`.
- Loops: `while`, `until`, `times`, `each`, `map`, `select`, `reduce`.
- Classes: `class Foo; end`. Modules: `module Bar; end`.
- Require: `require_relative "foo"` for local files; `require "sequel"` for gems.
- Exceptions: `begin ... rescue => e ... ensure ... end`; `raise MyError, "msg"`.
- Attributes: `attr_reader :x`, `attr_writer :x`, `attr_accessor :x`.
- `self` is current object. `self.foo` calls a class method.
- Freeze: `# frozen_string_literal: true` at top of file.
- File skeleton: `class X; end` in `lib/x.rb`, module `MyApp::X` in `lib/my_app/x.rb`.

## Sorbet types
- `require "sorbet-runtime"`; `extend T::Sig`.
- `sig { params(x: Integer).returns(String) }` above method.
- `T.let(value, Type)` to assert a type; `T.nilable(String)` for nil-or-string.
- `T::Struct` for typed value objects. `T::Enumerable`, `T::Array[...]`, `T::Hash[...]`.
- Put input dirs in `sorbet/config` (`--dir src`, `--dir lib`, `--dir bin`).

## Making it more OOP
- One class per file; file name matches class in snake_case (`tcp_scanner.rb` => `TcpScanner`).
- Give objects a single job. If a class does CLI + DB + network, split it.
- Split by role: services (use cases), repositories (DB), adapters (network/crypto), presenters (CSV/PDF).
- Inject dependencies in `initialize(db:, logger:)` instead of reaching for globals.
- Prefer composition over inheritance. Use modules for shared behaviour (`include` / `prepend`).
- Keep instance state small; pass data as method arguments when possible.
- Use private methods for internals: `private` then helpers below.
- Use custom errors: `class ScanError < StandardError; end` so rescue is precise.
- Value objects with `Struct.new(:host, :port, keyword_init: true)` or `T::Struct`.
- Namespacing: `module Sentinel; class Scanner; end; end` in `lib/sentinel/scanner.rb`.
- Duck typing is fine; Sorbet `sig` documents the expected shape at boundaries.
- Avoid class variables `@@x` and mutable globals; use instance state or dependency injection.
- Keep methods short (5-15 lines); extract when you need a comment to explain a block.
- Tests mirror classes: `spec/scanner_spec.rb` for `lib/scanner.rb`.

## Minimal example
```ruby
# frozen_string_literal: true

require "sorbet-runtime"

module Sentinel
  class TcpScanner
    extend T::Sig

    Port = Struct.new(:number, :state, keyword_init: true)

    sig { params(db: Object, timeout: Float).void }
    def initialize(db:, timeout: 0.5)
      @db = db
      @timeout = timeout
    end

    sig { params(host: String, ports: T::Array[Integer]).returns(T::Array[Port]) }
    def scan(host, ports)
      ports.map { |port| probe(host, port) }
    end

    private

    sig { params(host: String, port: Integer).returns(Port) }
    def probe(host, port)
      # TCP connect probe here; keep network code in this class only.
      Port.new(number: port, state: "closed")
    end
  end
end
```
