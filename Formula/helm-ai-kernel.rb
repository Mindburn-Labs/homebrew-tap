# frozen_string_literal: true

class HelmAiKernel < Formula
  desc "Fail-closed execution firewall for AI agents"
  homepage "https://github.com/Mindburn-Labs/helm-ai-kernel"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.16.0/helm-ai-kernel-darwin-arm64"
      sha256 "10e36abc7101b0e5818aac3452530e4a8e42a32d2b901b3638a602f818a4fffe"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.16.0/helm-ai-kernel-darwin-amd64"
      sha256 "ecef26ab85a361eba3b7eb373df93b0298595ddf37d577020ec205d47cf06c03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.16.0/helm-ai-kernel-linux-arm64"
      sha256 "7488d5423d5c75ff4de0319594dbea3fac8b94aac18e65c0f50abb9556e67956"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.16.0/helm-ai-kernel-linux-amd64"
      sha256 "467d337b19bb64a09ad2b8053ed347efb0c3e4346e6c7ed9205a3d36d9652cf1"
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
