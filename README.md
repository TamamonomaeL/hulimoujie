# 狐狸魔界 - 个人IT知识库

> 基于 [VitePress](https://vitepress.dev/) 构建，托管于 GitHub Pages

访问地址：**https://Tamamonomael.github.io/hulimoujie/**

---

## 一、首次上线步骤（只需做一次）

### 第一步：在 GitHub 创建仓库

1. 登录 https://github.com
2. 右上角点击 **+** → **New repository**
3. 仓库名填写：`hulimoujie`
4. 选择 **Public**（公开，GitHub Pages 免费版需要公开）
5. **不要**勾选 "Initialize this repository"
6. 点击 **Create repository**

### 第二步：在本地安装依赖

> 需要先安装 [Node.js](https://nodejs.org/)（建议 v20 LTS）

打开命令行，进入本项目目录：

```bash
cd hulimoujie
npm install
```

### 第三步：本地预览（可选）

```bash
npm run docs:dev
```

浏览器打开 http://localhost:5173 即可预览效果。

### 第四步：推送到 GitHub

```bash
cd hulimoujie
git init
git add .
git commit -m "feat: 初始化狐狸魔界知识库"
git branch -M main
git remote add origin https://github.com/Tamamonomael/hulimoujie.git
git push -u origin main
```

### 第五步：开启 GitHub Pages

1. 进入仓库页面 → **Settings** → 左侧 **Pages**
2. **Source** 选择 **GitHub Actions**
3. 保存后等待约 1-2 分钟
4. 访问 https://Tamamonomael.github.io/hulimoujie/ 即可看到网站

---

## 二、日常写作流程（以后每次更新）

```bash
# 1. 在 docs/ 对应目录下新建或编辑 .md 文件
# 2. 提交推送
git add .
git commit -m "docs: 添加 xxx 笔记"
git push
# 推送后 GitHub Actions 自动构建部署，约 1 分钟后生效
```

---

## 三、目录结构

```
hulimoujie/
├── docs/
│   ├── index.md              # 网站首页
│   ├── programming/          # 编程语言
│   │   ├── index.md
│   │   ├── python.md
│   │   ├── javascript.md
│   │   └── java.md
│   ├── tools/                # 工具与框架
│   │   ├── index.md
│   │   ├── git.md
│   │   ├── docker.md
│   │   └── linux.md
│   ├── algorithm/            # 算法笔记
│   │   ├── index.md
│   │   ├── sorting.md
│   │   └── data-structures.md
│   ├── bugs/                 # 踩坑记录
│   │   └── index.md
│   └── .vitepress/
│       └── config.ts         # 网站配置（导航、侧边栏等）
├── .github/workflows/
│   └── deploy.yml            # 自动部署脚本
├── package.json
└── .gitignore
```

---

## 四、如何新增分类

1. 在 `docs/` 下新建目录，如 `docs/database/`
2. 创建 `docs/database/index.md` 作为目录页
3. 在 `docs/.vitepress/config.ts` 的 `nav` 和 `sidebar` 中添加对应入口
4. `git push` 后自动发布
