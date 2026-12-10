# frozen_string_literal: true

class Ctxone < Formula
  desc "Persistent, searchable, accountable memory for AI agents"
  homepage "https://github.com/agentstatelabs/ctxone"
  version "1.5.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.5.0/ctxone-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9a12c7363627754f895823d280bcabaccaec12d94c4eabc5c43f281cf5ca2c20"
    end
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.5.0/ctxone-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "e5d77ab0f5f29791dc25c47abc3d0e231ac2bb12fa6cb92a6da8eacf75457637"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.5.0/ctxone-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17e2b0baf971db96b740040805db9d2ca5da271314e93faa6c9e62c2f2d52dda"
    end
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.5.0/ctxone-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b9c6ac0c673565891dac58f9ab44f1f859b3239116baf1f5f9cddade36a8677"
    end
  end

  def install
    bin.install "ctx"
    bin.install "ctxone-hub"
  end

  def caveats
    <<~EOS
      CtxOne is installed. Next steps:

        ctx init          # Auto-configure your AI tools (Claude Code, Cursor, etc.)
        ctx serve --http  # Start the Hub (port 3001)
        ctx serve --http --lens  # Hub + Lens web UI at http://localhost:3001
        ctx demo          # Seed demo data and see live token savings

      Docs: https://ctxone.com
    EOS
  end

  test do
    assert_match "ctx", shell_output("#{bin}/ctx --version")
  end
end
