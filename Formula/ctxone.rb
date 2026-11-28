# frozen_string_literal: true

class Ctxone < Formula
  desc "Persistent, searchable, accountable memory for AI agents"
  homepage "https://github.com/agentstatelabs/ctxone"
  version "1.4.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.0/ctxone-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "ba23df3e4474bc7d9d8e479b9e606c9facb8c11def224156f37edf73c842f41b"
    end
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.0/ctxone-v1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "5b65f0d9a20ed41e6764345e9dec7a1340fabd75af6f25e05d6a87bcf4afb8a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.0/ctxone-v1.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fafa4f1af24bef65726aa1a32553849daca1b0ae3553d795b8555eda35468899"
    end
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.0/ctxone-v1.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90c6fa57cd9bcdcca5f89f89b6ce09e5c3a3abac118ef1ae983bbb7eda2cac23"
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
