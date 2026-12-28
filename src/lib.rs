use zed_extension_api::{self as zed, LanguageServerId, Result};

struct CaplExtension;

impl zed::Extension for CaplExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        let command = worktree.which("capl-lsp").ok_or_else(|| {
            "capl-lsp was not found in PATH. Build it from the capl-lsp repository and copy \
             target/release/capl-lsp.exe into a directory on PATH."
                .to_string()
        })?;

        Ok(zed::Command {
            command,
            args: vec![],
            env: worktree.shell_env(),
        })
    }
}

zed::register_extension!(CaplExtension);
