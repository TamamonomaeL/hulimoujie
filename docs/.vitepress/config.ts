import { defineConfig } from 'vitepress'

export default defineConfig({
  title: '狐狸魔界',
  description: '个人IT编程知识库 - 记录、整理、分享',
  base: '/hulimoujie/',

  themeConfig: {
    logo: '🦊',
    siteTitle: '狐狸魔界',

    nav: [
      { text: '首页', link: '/' },
      { text: '编程语言', link: '/programming/' },
      { text: '工具与框架', link: '/tools/' },
      { text: '算法笔记', link: '/algorithm/' },
      { text: '踩坑记录', link: '/bugs/' },
    ],

    sidebar: {
      '/programming/': [
        {
          text: '编程语言',
          items: [
            { text: '目录', link: '/programming/' },
            { text: 'Python 笔记', link: '/programming/python' },
            { text: 'JavaScript 技巧', link: '/programming/javascript' },
            { text: 'Java 要点', link: '/programming/java' },
          ]
        }
      ],
      '/tools/': [
        {
          text: '工具与框架',
          items: [
            { text: '目录', link: '/tools/' },
            { text: 'Git 命令速查', link: '/tools/git' },
            { text: 'Docker 使用指南', link: '/tools/docker' },
            { text: 'Linux 常用命令', link: '/tools/linux' },
          ]
        }
      ],
      '/algorithm/': [
        {
          text: '算法笔记',
          items: [
            { text: '目录', link: '/algorithm/' },
            { text: '排序算法', link: '/algorithm/sorting' },
            { text: '数据结构', link: '/algorithm/data-structures' },
          ]
        }
      ],
      '/bugs/': [
        {
          text: '踩坑记录',
          items: [
            { text: '目录', link: '/bugs/' },
          ]
        }
      ],
    },

    socialLinks: [
      { icon: 'github', link: 'https://github.com/Tamamonomael' }
    ],

    search: {
      provider: 'local'
    },

    footer: {
      message: '用 VitePress 构建',
      copyright: 'Copyright © 2026 狐狸魔界'
    },

    editLink: {
      pattern: 'https://github.com/Tamamonomael/hulimoujie/edit/main/docs/:path',
      text: '在 GitHub 上编辑此页'
    }
  }
})
