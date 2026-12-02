class Datacircle < Formula
  desc "Find the best GTM APIs from the terminal"
  homepage "https://datacircle.dev"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/waynehamadi/datacircle-cli/releases/download/v0.1.0/datacircle_0.1.0_darwin_arm64.tar.gz"
      sha256 "246f4015eb569b8b0c4c33a226340f8a7c081f62bd24afdea2b8cd4a25faec9b"
    end
    on_intel do
      url "https://github.com/waynehamadi/datacircle-cli/releases/download/v0.1.0/datacircle_0.1.0_darwin_amd64.tar.gz"
      sha256 "96130013cdafa50fb4f9ea39ee965dff433970d6ce311a16545e6699399ae2d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/waynehamadi/datacircle-cli/releases/download/v0.1.0/datacircle_0.1.0_linux_arm64.tar.gz"
      sha256 "00b1bebd696ae3acedab16581330a3a2df7b18c004c6b6f8185127e3cf50b7b4"
    end
    on_intel do
      url "https://github.com/waynehamadi/datacircle-cli/releases/download/v0.1.0/datacircle_0.1.0_linux_amd64.tar.gz"
      sha256 "c737063d15c096e0eb413196e355fb74013cdfee1f55966cafb0885a3bf1e903"
    end
  end

  def install
    bin.install "datacircle"
  end

  test do
    assert_match "datacircle #{version}", shell_output("#{bin}/datacircle version")
    # A real call to Datacircle's open API: every API, by its slug.
    assert_match "email-finder", shell_output("#{bin}/datacircle apis --jq '.[].slug'")
  end
end
