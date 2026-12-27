# frozen_string_literal: true

class HelmAiKernel < Formula
  desc "Fail-closed execution firewall for AI agents"
  homepage "https://github.com/Mindburn-Labs/helm-ai-kernel"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.15.0/helm-ai-kernel-darwin-arm64"
      sha256 "3edf75e3780537233e85394a80ec061154cc231cd0cb9d40e9722da94c9142eb"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.15.0/helm-ai-kernel-darwin-amd64"
      sha256 "4b357c6858171c0de1b87cc00e5abd48dee6368ae8fada1dc22f54c4286fe022"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.15.0/helm-ai-kernel-linux-arm64"
      sha256 "f2f5dabdf7523d9ebac35b77a0688969b168077ef2bbdee276f53edb4a934730"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.15.0/helm-ai-kernel-linux-amd64"
      sha256 "fadf605123a9c60a29564dcaed90afe6574694fb8e0b733ba7b6571a9dd72261"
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
