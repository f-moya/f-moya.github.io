import { defineAstroPaperConfig } from "./src/types/config";

export default defineAstroPaperConfig({
  site: {
    url: "https://fmoya.dev/",
    title: "Federico Moyá",
    description: "Federico Moyá is a staff engineer working on backend and data infrastructure with PostgreSQL, ClickHouse, Rust and Ruby. Writing about databases, Rust and production engineering.",
    author: "Federico Moyá",
    profile: "https://fmoya.dev/about",
    ogImage: "default-og.jpg",
    lang: "en",
    timezone: "America/Montevideo",
    dir: "ltr",
  },
  posts: {
    perPage: 4,
    perIndex: 4,
  },
  features: {
    lightAndDarkMode: true,
    dynamicOgImage: true,
    showArchives: true,
    showBackButton: true,
    editPost: { enabled: false },
    search: "pagefind",
    toc: true,
  },
  socials: [
    { name: "github",   url: "https://github.com/f-moya" },
    { name: "linkedin", url: "https://www.linkedin.com/in/federico-moya" },
  ],
  shareLinks: [
    { name: "whatsapp", url: "https://wa.me/?text=" },
    { name: "facebook", url: "https://www.facebook.com/sharer.php?u=" },
    { name: "x",        url: "https://x.com/intent/post?url=" },
    { name: "telegram", url: "https://t.me/share/url?url=" },
    { name: "pinterest", url: "https://pinterest.com/pin/create/button/?url=" },
    { name: "mail",     url: "mailto:?subject=See%20this%20post&body=" },
  ],
});