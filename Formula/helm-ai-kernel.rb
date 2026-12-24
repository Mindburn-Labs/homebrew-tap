# frozen_string_literal: true

class HelmAiKernel < Formula
  desc "Fail-closed execution firewall for AI agents"
  homepage "https://github.com/Mindburn-Labs/helm-ai-kernel"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.1/helm-ai-kernel-darwin-arm64"
      sha256 "c60250f779f85125d4c6bffb8b3cd4f42445715b9fed175e0fe3167048c913c2"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.1/helm-ai-kernel-darwin-amd64"
      sha256 "89daf1513918a265bbdfe0d6b367b5b37de516f4a9d588bb96f1b6f142dba26d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.1/helm-ai-kernel-linux-arm64"
      sha256 "e01b25c1aa58725f36bc43537420487b1a046b2eced3537044bbde06f8c64fed"
    else
      url "https://github.com/Mindburn-Labs/helm-ai-kernel/releases/download/v0.14.1/helm-ai-kernel-linux-amd64"
      sha256 "a36c58d9985dcd4d8ae67f762fa054f0760aca99ce345ec64bfed5a2aa18eec2"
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
