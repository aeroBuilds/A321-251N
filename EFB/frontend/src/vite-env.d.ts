/// <reference types="vite/client" />

interface ImportMetaEnv {
    readonly VITE_LANGSEARCH_API_KEY: string
}

interface ImportMeta {
    readonly env: ImportMetaEnv
}