# xq5he's Homebrew Tap

A Homebrew tap containing useful tools and utilities.

## Available Formulas

### 🦀 avro-to-json

Fast Rust-powered Avro to JSON converter with comprehensive codec support.

**Features:**
- Full Avro data type support including logical types
- Comprehensive compression codec support (zstandard, snappy, bzip2, xz) 
- Colored JSON output with syntax highlighting
- Pretty printing and flexible output formats
- High performance Rust implementation

## Installation

First, add this tap to your Homebrew:

```bash
brew tap xq5he/tap
```

Then install the formula:

```bash
brew install avro-to-json
```

## Usage

```bash
# Convert Avro to pretty JSON with colors
avro-to-json -i data.avro --pretty --color

# Output as JSON array  
avro-to-json -i data.avro --array --pretty

# Save to file
avro-to-json -i data.avro -o output.json

# Show help
avro-to-json --help
```

## Development

This tap is maintained by [xq5he](https://github.com/xq5he).

### Adding New Formulas

To add a new formula:
1. Create a new `.rb` file in the `Formula/` directory
2. Follow Homebrew's formula guidelines
3. Test the formula locally with `brew install --build-from-source ./Formula/your-formula.rb`
4. Submit a pull request

## Links

- [Homebrew Documentation](https://docs.brew.sh/)
- [Formula Cookbook](https://docs.brew.sh/Formula-Cookbook)

---

🤖 **Note**: Some tools in this tap were developed with assistance from Warp AI, showcasing the power of AI-assisted development.
