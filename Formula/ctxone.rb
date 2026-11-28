# frozen_string_literal: true

class Ctxone < Formula
  desc "Persistent, searchable, accountable memory for AI agents"
  homepage "https://github.com/agentstatelabs/ctxone"
  version "1.4.1"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.1/ctxone-v1.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "0caa3630a310134592cb07a941e9685bbca3d7e403f621aa52aedb3e536e3c0c"
    end
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.1/ctxone-v1.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "37a44512e19fafb4abdc6ee0d362bdbd5f57900ddc0ef2a4977b57f97b1445be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.1/ctxone-v1.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "304f1978115eb51788d2db1c9a6bd829c70df492784421210b3214c5be9d6835"
    end
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.1/ctxone-v1.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "372bdb72f706a78940ef107689b849fed8d24b5671441cdca28568d7e31f6dcb"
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
