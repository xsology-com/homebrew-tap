# SYN-35: Peek's repo is private, so its Release assets can't be fetched
# anonymously — a plain `releases/download` URL gets GitHub's login page
# and brew reports a (bogus) checksum mismatch on the HTML. This strategy
# keeps the cask's URL a standard release link (see below) and, only at
# download time, resolves the asset through the authenticated GitHub API,
# attaching the first credential Homebrew finds (HOMEBREW_GITHUB_API_TOKEN
# env var, a gh CLI credential, or a keychain credential).
#
# Adapted from Workbrew's guide
# (https://workbrew.com/docs/authenticate-private-formula-artifacts);
# verified against the Homebrew internals of 7.0.10.
class GitHubReleaseAssetDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super
    match = url.match %r{^https://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^/]+)$}
    raise CurlDownloadStrategyError.new(url, "Not a GitHub release asset URL.") unless match

    @owner, @repo, @tag, @filename = match.captures
  end

  private

  def asset
    @asset ||= begin
      release = GitHub::API.open_rest(
        GitHub.url_to("repos", @owner, @repo, "releases", "tags", @tag),
        scopes: ["repo"],
      )

      asset = release.fetch("assets").find { |a| a.fetch("name") == @filename }
      raise CurlDownloadStrategyError.new(url, "No release asset named #{@filename} found.") unless asset

      asset
    end
  end

  # The metadata brew records (basename, mtime, size, content-type) comes
  # from the API response; the actual bytes are fetched in _fetch below,
  # with the credential attached.
  def resolve_url_basename_time_file_size(_url, timeout: nil)
    [
      asset.fetch("url"),
      @filename,
      Time.parse(asset.fetch("updated_at")),
      asset.fetch("size"),
      asset.fetch("content_type"),
      false,
    ]
  end

  def _fetch(url:, resolved_url:, timeout:)
    token = GitHub::API.credentials
    header = ["Accept: application/octet-stream"]
    header << "Authorization: Bearer #{token}" unless token.empty?
    curl_download(resolved_url, to: temporary_path, try_partial: @try_partial, timeout:, header:)
  end
end

# Version and sha256 are updated on every dotted-triple release (vX.Y.Z)
# by Peek's GitHub Actions release workflow — the `url` line is templated
# on version alone, so nothing else in the cask needs touching. The
# all-zeros sha256 below is a seed: it is never consumed for an install
# before the workflow replaces it with the CI-built DMG's actual hash.
# Homebrew reserves lowercase cask tokens (brew 7 lowercases every token
# before short-name resolution, so a title-cased token here can never
# load). The human-facing name and the app stay title-cased; both
# `brew install --cask peek` and `brew install --cask Peek` resolve.
cask "peek" do
  version "0.3.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/tblair/Peek/releases/download/v#{version}/Peek.dmg",
      using: GitHubReleaseAssetDownloadStrategy

  name "Peek"
  desc "Fast, minimalistic, keyboard-driven image viewer for macOS"
  homepage "https://github.com/tblair/Peek"

  app "Peek.app"
end
