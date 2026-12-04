# powehi-l/tap

收录 [PandaTv](https://github.com/7788dev/PandaTv) 等 cask 的个人 [Homebrew tap](https://docs.brew.sh/Taps)，由 GitHub Actions 自动跟进上游的新版本。

## 安装

需要 macOS 13 (Ventura) 或更高版本，支持 Apple Silicon 和 Intel。

```sh
brew install --cask --no-quarantine powehi-l/tap/pandatv
```

- PandaTv 没有 macOS 签名和公证。加上 `--no-quarantine` 可以避免被 Gatekeeper 拦截；不加的话首次打开需要到「系统设置 → 隐私与安全性」选择「仍要打开」，或者执行 `xattr -cr /Applications/Panda.app`。
- Homebrew 7 起需要信任第三方 tap。用上面这样的全限定名安装会自动信任该 cask；要信任整个 tap（例如为了 `brew audit`、`brew livecheck`），执行 `brew trust powehi-l/tap`。

## 更新与卸载

```sh
brew update && brew upgrade --cask powehi-l/tap/pandatv
brew uninstall --cask powehi-l/tap/pandatv   # 加 --zap 会连同 ~/Library 下的数据一起删除
```

应用内也有「检查更新」，但请用 brew 升级，否则 brew 记录的版本会和实际安装的不一致。

## 自动跟进上游

[`.github/workflows/autobump.yml`](.github/workflows/autobump.yml) 每 6 小时运行一次，全部使用 Homebrew 自带的命令和官方 Action：

1. `brew livecheck --json` 找出版本落后的 cask。
2. 对每个落后的 cask 运行 `brew bump-cask-pr --write-only --commit`：下载各个架构的安装包、更新 SHA-256 和版本号，跑 `brew audit` 与 `brew style --fix`，然后生成一个提交。
3. `brew test-bot --only-casks` 在 macOS runner 上审计并实际安装、卸载这些 cask。
4. 测试通过后用 `Homebrew/actions/git-try-push` 推送到 `main`。用 `GITHUB_TOKEN` 推送的提交不会再触发 `tests.yml`，所以安装测试放在推送之前。

某个 cask 升级失败不会影响其他 cask，但这次运行会被标记为失败，方便发现问题。

这个文件基于 `brew tap-new` 生成的模板，以及 Homebrew 官方 [homebrew/cask 仓库自己的 autobump workflow](https://github.com/Homebrew/homebrew-cask/blob/HEAD/.github/workflows/autobump.yml)。和模板唯一的区别是用提交代替 PR：默认的 `GITHUB_TOKEN` 创建的 PR 不会触发测试，`brew pr-automerge` 也因此永远不会合并它。如果更希望每个更新都经过 PR 审阅，可以把 `autobump.yml` 改回模板里的 `brew bump --no-fork --open-pr --tap="$TAP_NAME"`，再用一个个人访问令牌作为 `HOMEBREW_GITHUB_API_TOKEN`。

## 添加其他项目

在 `Casks/` 里放一个普通的 cask，并带上 `livecheck` 块，workflow 会自动发现它：

```ruby
cask "foo" do
  version "1.0.0"
  sha256 "…"

  url "https://github.com/<owner>/<repo>/releases/download/v#{version}/Foo-#{version}.dmg"
  name "Foo"
  desc "What the app does"
  homepage "https://example.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Foo.app"
end
```

- 只要 `brew livecheck` 能查到最新版本的 cask 都可以，不限于是不是托管在 GitHub 上。
- Apple Silicon 和 Intel 安装包不同时，加上 `arch arm: "arm64", intel: "x64"`，URL 里用 `#{arch}`，并把 `sha256` 写成 `sha256 arm: "…", intel: "…"`。
- 可以先用 `brew create --cask <安装包地址>` 生成草稿。cask 名字要全局唯一，和官方源重名的话安装时需要写全限定名。
- 建议通过 PR 添加新 cask：`tests.yml` 会在 macOS 上实际安装一次。直接推送到 `main` 时它只检查语法。
- 这个 workflow 只升级 cask。formula 以后可以用同样的方式处理：`brew bump-formula-pr --write-only --commit`。

## 手动运行

在 Actions 页面手动运行 *brew bump*，或在本地：

```sh
brew trust powehi-l/tap
brew livecheck --tap powehi-l/tap --casks
brew bump-cask-pr --write-only --commit --no-fork --version=<版本> powehi-l/tap/pandatv
```

`brew livecheck` 查询 GitHub release 时走 GitHub API，匿名请求的额度很小，必要时设置 `HOMEBREW_GITHUB_API_TOKEN`。

## 目录

| 路径 | 作用 |
| --- | --- |
| `Casks/` | Cask 定义 |
| `.github/workflows/autobump.yml` | 定时检查并升级 cask |
| `.github/workflows/tests.yml` | 推送和 PR 时运行 `brew test-bot`，只改 workflow 或 README 时跳过 |
| `.github/workflows/publish.yml` | 手动发布 formula 的 bottle |

`brew help`、`man brew`，或参考 [Homebrew 文档](https://docs.brew.sh)。
