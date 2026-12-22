# frozen_string_literal: true

class HelmAiKernel < Formula
  desc "Fail-closed execution firewall for AI agents"
  homepage "https://github.com/Mindburn-Labs/helm-ai-kernel"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.0/helm-ai-kernel-darwin-arm64"
      sha256 "803d608cca0238c2f7a71ae6ab075dabd4196138c28f875bd4485ad33a217368"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.0/helm-ai-kernel-darwin-amd64"
      sha256 "e509d27c090d7e1bf7ed5daa6a893d84c3cfd3068101d4be9b52340c70f89c4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.0/helm-ai-kernel-linux-arm64"
      sha256 "efaf792d7ef69b2011594ad11f41a5e3e8512d622bf2782aaa53b08a4aab951b"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.0/helm-ai-kernel-linux-amd64"
      sha256 "d0df95153993360740327b82c6a0dab792b63c15413d2ce018c0a6de349c88df"
    end
  end

  def install
    binary = Dir["helm-ai-kernel-*"].first || "helm-ai-kernel"
    bin.install binary => "helm-ai-kernel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/helm-ai-kernel version 2>&1")
    # The coding-agent hook denies a destructive shell command and signs a receipt.
    payload = '{"hook_event_name":"PreToolUse","tool_name":"Bash","tool_input":{"command":"rm -rf ~/project"}}'
    command = "#{bin}/helm-ai-kernel hook pre-tool --client claude-code --data-dir #{testpath}/.helm"
    output = pipe_output(command, payload, 0)
    assert_match(/"permissionDecision":"deny"/, output)
    assert_predicate testpath/".helm/receipts/hooks", :directory?
  end
end
