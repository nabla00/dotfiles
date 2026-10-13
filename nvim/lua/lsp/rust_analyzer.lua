local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true
capabilities.textDocument.completion.completionItem.resolveSupport = {
  properties = { "documentation", "detail", "additionalTextEdits" },
}
capabilities.textDocument.completion.contextSupport = true

vim.lsp.config("rust_analyzer", {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", ".git" },

  capabilities = capabilities,

  settings = {
    ["rust-analyzer"] = {
      -- ── Cargo / workspace scope ──────────────────────────────
      cargo = {
        -- Use a separate target dir from your normal `cargo build`/`cargo run`.
        -- This is the single biggest win for large workspaces: it stops
        -- rust-analyzer and your terminal builds from fighting over the
        -- same lock/incremental cache and invalidating each other.
        targetDir = true,

        -- Don't build all targets (bins+tests+benches+examples) just to
        -- get diagnostics — cuts a lot of redundant compilation.
        allTargets = false,

        -- If you don't need proc-macro-heavy build script output for most
        -- crates, this trims a lot of `cargo check` work. Leave true if you
        -- rely on generated code (e.g. via build.rs codegen) for correctness.
        buildScripts = { enable = true },
      },

      -- ── Startup cost ─────────────────────────────────────────
      cachePriming = {
        -- Skip pre-warming the cache for the whole workspace on startup.
        -- This is what makes initial indexing feel like it takes forever
        -- on big projects — disabling it means first-use-per-file is
        -- slightly slower, but startup is dramatically faster.
        enable = false,
      },

      -- ── CPU / core usage ─────────────────────────────────────
      -- Cap worker threads instead of letting it use every core.
      -- Tune to (num_cores / 2) or so — leaves room for your terminal,
      -- compiler, etc.
      numThreads = 4,

      -- ── Memory ───────────────────────────────────────────────
      lru = {
        -- Lower the in-memory cache of parsed/analyzed items.
        -- Trades some recompute CPU for materially lower RAM.
        capacity = 128,
      },

      -- Only index your workspace crates for symbol search, not the
      -- full dependency graph (huge for RAM/time on projects with many deps).
      workspace = {
        symbol = {
          search = {
            scope = "workspace",
          },
        },
      },

      -- ── check-on-save ────────────────────────────────────────
      checkOnSave = true,
      check = {
        command = "check",   -- use `clippy` only if you really want lints on save
        allTargets = false,
        workspace = false,   -- check only the touched crate, not entire workspace
        extraArgs = { "--jobs", "4" }, -- belt-and-suspenders, some versions read this instead 
      },
      
      extraEnv = {
        CARGO_BUILD_JOBS = "4",   -- caps parallelism of cargo check/build itself
      },
      
      -- ── Proc macros ──────────────────────────────────────────
      -- Keep enabled if you use serde/tokio/etc (most real projects do,
      -- and disabling breaks completion/goto-def inside macro-generated code).
      -- Set to false only as a last resort for max speed.
      procMacro = {
        enable = true,
      },

      -- ── File watching / excludes ─────────────────────────────
      files = {
        excludeDirs = { "target", ".git", "node_modules" },
      },

      -- ── Diagnostics noise/cost ───────────────────────────────
      diagnostics = {
        experimental = { enable = false },
      },
    },
  },
})
