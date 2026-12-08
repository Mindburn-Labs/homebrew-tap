# frozen_string_literal: true

class HelmAiKernel < Formula
  desc "Fail-closed execution firewall for AI agents"
  homepage "https://github.com/Mindburn-Labs/helm-ai-kernel"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.13.1/helm-ai-kernel-darwin-arm64"
      sha256 "ee39870ab366d6e16fd63239e07e25f5cb304b244ef86371fcb7a82635228793"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.13.1/helm-ai-kernel-darwin-amd64"
      sha256 "f778d3bea47d6153fee8e8ab857909ab3ea8aa66c7102000d228454cdbd40196"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.13.1/helm-ai-kernel-linux-arm64"
      sha256 "db53cca7ff2f7f4cb0b630d244909d45687b4fc016c52c6c4e7541e0f52b8487"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.13.1/helm-ai-kernel-linux-amd64"
      sha256 "e446ec9b150df81c515f405407e4e8bc13e44dade4dcd3a2ee1d75bf33874e48"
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
