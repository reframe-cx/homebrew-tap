class Reframe < Formula
  desc "Official CLI for Reframe CX — script AI receptionist pricing, outbound calls, leads, messaging, webhooks, and MCP tools"
  homepage "https://reframe.cx/developers/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reframe-cx/cli/releases/download/v0.1.0/reframe-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "03256228355dec6c9f434b80b5b2758baab140fc30795cf436b5e5cd8c5013cc"
    end
    on_intel do
      url "https://github.com/reframe-cx/cli/releases/download/v0.1.0/reframe-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "212c3a4507cdbb149b49d298b4f69b5f62c096f697c174a6fd42d5dcb9205a4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reframe-cx/cli/releases/download/v0.1.0/reframe-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf21aebfb72509837ec4d4a6b61482ec1e4195b2497570e107e02e108839254f"
    end
    on_intel do
      url "https://github.com/reframe-cx/cli/releases/download/v0.1.0/reframe-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "245b767dffbab3be38ec0f8883a18e68bd4e89742f1917833777abf27b00ca99"
    end
  end

  def install
    bin.install "reframe"
    bash_completion.install "completions/reframe.bash" => "reframe" if File.exist?("completions/reframe.bash")
    zsh_completion.install "completions/_reframe" if File.exist?("completions/_reframe")
    fish_completion.install "completions/reframe.fish" if File.exist?("completions/reframe.fish")
  end

  test do
    assert_match "reframe #{version}", shell_output("#{bin}/reframe --version")
  end
end
