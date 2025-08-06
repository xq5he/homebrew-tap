class AvroToJson < Formula
  desc "Fast Rust-powered Avro to JSON converter with comprehensive codec support"
  homepage "https://github.com/xq5he/avro-to-json"
  url "https://github.com/xq5he/avro-to-json/archive/v0.1.0.tar.gz"
  sha256 "8d3fcc93cb455723d0a932adb24eb460acfb0ce4d0a654eb40367ea0d549e667"
  license "MIT"
  head "https://github.com/xq5he/avro-to-json.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # Create a simple test to verify the binary works
    assert_match "Converts Avro files to JSON format", shell_output("#{bin}/avro-to-json --help")
    
    # Test version output
    assert_match "avro-to-json", shell_output("#{bin}/avro-to-json --version")
  end

  def caveats
    <<~EOS
      🎉 Avro to JSON Converter installed successfully!
      
      ✨ Key Features:
      • Full Avro data type support (including logical types)
      • Comprehensive codec support (zstandard, snappy, bzip2, xz)
      • Colored JSON output with syntax highlighting
      • Pretty printing and flexible output formats
      
      🚀 Quick Start:
        avro-to-json -i data.avro --pretty --color
        avro-to-json -i data.avro --array --pretty
        avro-to-json -i data.avro -o output.json
      
      📖 For more information: #{homepage}
      
      🤖 Developed with assistance from Warp AI
    EOS
  end
end
