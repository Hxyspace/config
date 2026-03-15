
# neovim config

这套配置已适配 `Neovim 0.12`，插件管理器已从 `packer.nvim` 迁移为 `lazy.nvim`。

## 目录结构

```bash
.
├── init.lua                # 入口
├── lua
│   ├── lsp                 # LSP 相关配置
│   ├── plugins.lua         # lazy.nvim 插件声明与 bootstrap
│   └── user
│       ├── conf            # 各插件配置
│       ├── keymaps.lua     # 快捷键
│       └── options.lua     # 原生选项与基础初始化
└── README.md
```

## 依赖

- `neovim >= 0.12`
- `git`
- `fd`，用于文件搜索
- `ripgrep`，用于文本搜索

## 安装与初始化

首次启动 `nvim` 时会自动安装 `lazy.nvim`。插件本身建议在进入 Neovim 后手动执行一次 `:Lazy sync` 来安装和同步。

如果你没有把本机 SSH 公钥加入 GitHub 账户，需要把 `lua/plugins.lua` 里的这一段改成注释，恢复使用默认的 `https`：

```lua
git = {
  -- url_format = "git@github.com:%s.git",
},
```

当前配置保留了 SSH 拉取 GitHub 插件仓库的设定；在访问 GitHub 不稳定但 SSH 可用时，这样通常更顺手。

## lazy.nvim 常用命令

| 命令 | 说明 |
| :-- | :-- |
| `:Lazy` | 打开 lazy 面板 |
| `:Lazy sync` | 安装/更新/清理插件 |
| `:Lazy update` | 更新插件 |
| `:Lazy clean` | 清理未使用插件 |
| `:Lazy health` | 检查 lazy 运行状态 |

`packer.nvim` 的 `PackerInstall` / `PackerSync` / `PackerClean` 已不再使用。

## LSP 服务

当前配置使用 `mason.nvim` + `mason-lspconfig.nvim` 管理语言服务。

常用命令：

```vim
:Mason
:MasonInstall clangd
:MasonInstall cmake-language-server
:MasonInstall rust-analyzer
:MasonInstall json-lsp
```

默认会通过 `mason-lspconfig` 关注这些服务：`clangd`、`cmake`、`jsonls`、`rust_analyzer`。

LSP 的主要配置在 `lua/lsp/mason.lua`、`lua/lsp/cmp.lua` 和 `lua/lsp/lspconfig.lua` 中，已经按 `Neovim 0.12` 的 `vim.lsp.config()` / `vim.lsp.enable()` 方式适配。

## 相关快捷键

注：`<leader>` 键为空格。

|       按键      |          功能           |
| :-------------: | :---------------------: |
|     `<C-j>`     |     切换到下边窗口      |
|     `<C-k>`     |     切换到上边窗口      |
|     `<C-h>`     |     切换到左边窗口      |
|     `<C-l>`     |     切换到右边窗口      |
|     `<C-n>`     |   切换到下个 buffer     |
|     `<C-p>`     |   切换到上个 buffer     |
| `<leader><C-w>` |    关闭当前 buffer      |
| `<leader>1..9`  | 切换到相应序号 buffer   |
|       `H`       |        跳到行首         |
|       `L`       |        跳到行尾         |
|     `<Tab>`     |  列表选择 / 跳出括号    |
|  `<leader>e`    |     打开文件浏览器      |
|  `<leader>sb`   |      打开大纲导航       |
|  `<leader>ff`   |        查找文件         |
|  `<leader>fg`   |        查找文本         |
|  `<leader>fb`   |      查找 buffer        |
|  `<leader>fh`   |     查找帮助文档        |
|  `<leader>gD`   |     跳转到函数声明      |
|  `<leader>gd`   |     跳转到函数定义      |
|  `<leader>gb`   |       返回跳转前        |
|  `<leader>gh`   |      显示函数说明       |
|  `<leader>ss`   |   头文件 / 源文件切换   |
|  `<leader>rn`   |       变量重命名        |
|  `<leader>fm`   |       格式化代码        |
|  `<leader>lr`   |     查找变量引用位置    |
|  `<leader>dk`   | 跳转到上一个警告 / 错误 |
|  `<leader>dj`   | 跳转到下一个警告 / 错误 |
|  `<leader>gl`   |   显示警告 / 错误说明   |
|  `<leader>dq`   |   显示所有警告 / 错误   |
|      `[c`       |     git 上一处修改      |
|      `]c`       |     git 下一处修改      |
|  `<leader>hv`   |    显示 git 详细修改    |

## 其他

- 暗色 / 亮色主题切换：`:SwitchColor [dark/light]`
