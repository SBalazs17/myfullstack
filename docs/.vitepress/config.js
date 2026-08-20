import { defineConfig } from 'vitepress'

export default defineConfig({
  title: 'MyFullstack',
  description: 'MyFullstack projekt dokumentáció',

  vite: {
    server: {
      host: '0.0.0.0',
      allowedHosts: ['docs.vm1.test']
    }
  },

  themeConfig: {
    nav: [
      {
        text: 'Kezdőlap',
        link: '/'
      }
    ]
  }
})