use std::fs;

use zed_extension_api::{self as zed, LanguageServerId, Result};

const LANGUAGE_SERVER_REPO: &str = "chengysheng/capl-lsp";

struct CaplExtension {
    cached_binary_path: Option<String>,
}

impl CaplExtension {
    /// Finds `capl-lsp` on `PATH`, otherwise downloads the matching release
    /// binary from GitHub and caches it in the extension's working directory.
    fn server_binary_path(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<String> {
        if let Some(path) = worktree.which("capl-lsp") {
            return Ok(path);
        }

        let (platform, arch) = zed::current_platform();
        let (os, exe_suffix) = match platform {
            zed::Os::Windows => ("windows", ".exe"),
            zed::Os::Mac => ("macos", ""),
            zed::Os::Linux => ("linux", ""),
        };
        let arch = match arch {
            zed::Architecture::Aarch64 => "aarch64",
            zed::Architecture::X86 => "x86",
            zed::Architecture::X8664 => "x86_64",
        };
        // Asset names published in chengysheng/capl-lsp GitHub releases.
        let asset_name = format!("capl-lsp-{os}-{arch}{exe_suffix}");

        if let Some(path) = &self.cached_binary_path {
            if fs::metadata(path).is_ok_and(|stat| stat.is_file()) {
                return Ok(path.clone());
            }
        }

        zed::set_language_server_installation_status(
            language_server_id,
            &zed::LanguageServerInstallationStatus::CheckingForUpdate,
        );
        let release = zed::latest_github_release(
            LANGUAGE_SERVER_REPO,
            zed::GithubReleaseOptions {
                require_assets: true,
                pre_release: false,
            },
        )?;

        let asset = release
            .assets
            .iter()
            .find(|asset| asset.name == asset_name)
            .ok_or_else(|| {
                let available = release
                    .assets
                    .iter()
                    .map(|asset| asset.name.as_str())
                    .collect::<Vec<_>>()
                    .join(", ");
                format!(
                    "no {asset_name:?} asset in the capl-lsp {} release (available: {available}). \
                     Build capl-lsp from source and put the binary on PATH instead.",
                    release.version
                )
            })?;

        let version_dir = format!("capl-lsp-{}", release.version);
        fs::create_dir_all(&version_dir)
            .map_err(|error| format!("failed to create directory: {error}"))?;
        let binary_path = format!("{version_dir}/{asset_name}");

        if !fs::metadata(&binary_path).is_ok_and(|stat| stat.is_file()) {
            zed::set_language_server_installation_status(
                language_server_id,
                &zed::LanguageServerInstallationStatus::Downloading,
            );
            zed::download_file(
                &asset.download_url,
                &binary_path,
                zed::DownloadedFileType::Uncompressed,
            )
            .map_err(|error| format!("failed to download capl-lsp: {error}"))?;
            zed::make_file_executable(&binary_path)?;

            // Remove binaries from older versions.
            let entries = fs::read_dir(".")
                .map_err(|error| format!("failed to list working directory: {error}"))?;
            for entry in entries {
                let entry =
                    entry.map_err(|error| format!("failed to load directory entry: {error}"))?;
                if entry.file_name().to_str() != Some(&version_dir) {
                    fs::remove_dir_all(entry.path()).ok();
                }
            }
        }

        self.cached_binary_path = Some(binary_path.clone());
        Ok(binary_path)
    }
}

impl zed::Extension for CaplExtension {
    fn new() -> Self {
        Self {
            cached_binary_path: None,
        }
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        let command = self.server_binary_path(language_server_id, worktree)?;
        Ok(zed::Command {
            command,
            args: vec![],
            env: worktree.shell_env(),
        })
    }
}

zed::register_extension!(CaplExtension);
