import '../index.css'
import { useState } from 'react'

const LANGSEARCH_API_KEY = import.meta.env.VITE_LANGSEARCH_API_KEY ?? ''

export default function BrowserPage({ language }: { language: 'en' | 'es' | 'fr' | 'de' }) {
    const LABELS: Record<'en' | 'es' | 'fr' | 'de', { title: string; placeholder: string; search: string; results: string; error: string; noResults: string }> = {
        en: {
            title: 'AeroSearch', // Decide between this, AeroBrowse, AeroBrowser, or aeroBrowse.
            placeholder: 'Search the web...',
            search: 'Search',
            results: 'Results',
            error: 'Search failed.',
            noResults: 'No results found.',
        },
        es: {
            title: 'Navegador',
            placeholder: 'Buscar en la web...',
            search: 'Buscar',
            results: 'Resultados',
            error: 'La búsqueda falló.',
            noResults: 'No se encontraron resultados.',
        },
        fr: {
            title: 'Navigateur',
            placeholder: 'Rechercher sur le web...',
            search: 'Rechercher',
            results: 'Résultats',
            error: 'La recherche a échoué.',
            noResults: 'Aucun résultat trouvé.',
        },
        de: {
            title: 'Browser',
            placeholder: 'Im Web suchen...',
            search: 'Suchen',
            results: 'Ergebnisse',
            error: 'Suche fehlgeschlagen.',
            noResults: 'Keine Ergebnisse gefunden.',
        },
    }

    const t = LABELS[language]

    const isConfigured = !!LANGSEARCH_API_KEY

    const [query, setQuery] = useState('')
    const [results, setResults] = useState<Array<{ title: string; url: string; description: string }>>([])
    const [loading, setLoading] = useState(false)
    const [error, setError] = useState<string | null>(null)

    const search = async (): Promise<void> => {
        if (!query.trim()) return
        if (!isConfigured) {
            setError(t.error)
            return
        }

        setLoading(true)
        setError(null)
        setResults([])

        try {
            const response = await fetch('https://api.langsearch.com/v1/web-search', {
                method: 'POST',
                headers: {
                    'Authorization': `Bearer ${LANGSEARCH_API_KEY}`,
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({ query, freshness: 'noLimit', count: 10 }),
            })
            if (!response.ok) throw new Error(`HTTP ${response.status}`)

            const data = await response.json()
            const items = (data.data?.webPages?.value ?? []).map((item: { name: string; url: string; snippet: string }) => ({
                title: item.name,
                url: item.url,
                description: item.snippet,
            }))
            setResults(items)
        } catch (err) {
            setError(err instanceof Error ? err.message : t.error)
        } finally {
            setLoading(false)
        }
    }

    return (
        <div className="EFB-box EFB-animate">
            <h1 className="page-title">{t.title}</h1>
            {!isConfigured && (
                <div style={{ marginTop: 16, padding: 16, borderRadius: 8, background: 'rgba(30,58,138,0.1)', border: '1px solid var(--EFB-row-border)' }}>
                    <p style={{ margin: 0, fontSize: '0.9rem', color: 'var(--EFB-fg-dim)' }}>
                        Web search requires a LangSearch API key. Set <code>VITE_LANGSEARCH_API_KEY</code> in <code>.env</code> (see <code>.env.example</code>).
                        <br />Get a key at <a href="https://langsearch.com/" target="_blank" rel="noopener noreferrer" style={{ color: 'var(--EFB-active)' }}>langsearch.com</a>.
                    </p>
                </div>
            )}
            <div style={{ marginTop: 24, display: 'flex', flexDirection: 'column', gap: 12, width: '100%' }}>
                {/* WIP: text input is not working yet in the X-Plane browser. */}
                <input
                    type="text"
                    placeholder={t.placeholder}
                    value={query}
                    onChange={(e): void => setQuery(e.target.value)}
                    onKeyDown={(e): void => { if (e.key === 'Enter') search() }}
                    className="browser-input"
                    autoComplete="off"
                />
                <button
                    type="button"
                    onClick={search}
                    disabled={loading || !query.trim()}
                    className={`browser-search-btn ${loading ? 'is-loading' : ''}`}
                >
                    {loading ? 'Searching...' : t.search}
                </button>
                {error && (
                    <p style={{ color: 'var(--EFB-icon-inactive)', fontSize: '0.9rem', margin: 0 }}>{error}</p>
                )}
                {loading && !error && (
                    <p style={{ fontSize: '0.9rem', margin: 0 }}>Searching...</p>
                )}
                {results.length > 0 && (
                    <>
                        <h2 style={{ marginTop: 16, fontSize: '1.1rem' }}>{t.results}</h2>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                            {results.map((r, i) => (
                                <div key={i} style={{ borderBottom: '1px solid rgba(30,58,138,0.2)', paddingBottom: 8, marginBottom: 8 }}>
                                    <a href={r.url} style={{ color: 'var(--EFB-active)', textDecoration: 'none', fontWeight: 600 }}>{r.title}</a>
                                    <p style={{ margin: 4, fontSize: '0.9rem', color: 'var(--EFB-fg-dim)' }}>{r.description}</p>
                                    <p style={{ margin: 0, fontSize: '0.8rem', color: 'var(--EFB-fg-dim)', wordBreak: 'break-all' }}>{r.url}</p>
                                </div>
                            ))}
                        </div>
                    </>
                )}
                {results.length === 0 && !loading && !error && query.trim() && (
                    <p style={{ fontSize: '0.9rem', color: 'var(--EFB-fg-dim)', margin: 0 }}>{t.noResults}</p>
                )}
            </div>
        </div>
    )
}
