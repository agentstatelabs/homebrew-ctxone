# frozen_string_literal: true

class Ctxone < Formula
  desc "Persistent, searchable, accountable memory for AI agents"
  homepage "https://github.com/agentstatelabs/ctxone"
  version "1.4.3"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.3/ctxone-v1.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "66408562a2c8ca823a04553346506cdfaae72d6add0eac52c4d30586f6dfcb2c"
    end
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.3/ctxone-v1.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "7cf21a7e836b55ed8abf3992ca32ee1a0e8be9d0ba4ef63117178ec6558bc0bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.3/ctxone-v1.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebe80af5511c942b5f20f2ef5caf912e63ac5db77016a915d433ea2e765b8c72"
    end
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.3/ctxone-v1.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d297dc0a9f662a9f34b00a48ab0af16d541bac7da11484a0e3c6b0deabdc5e1"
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
