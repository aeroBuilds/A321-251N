import '../index.css'

export default function FileExplorerPage({ language }: { language: 'en' | 'es' | 'fr' | 'de' }) {
    const LABELS: Record<'en' | 'es' | 'fr' | 'de', { title: string; comingSoon: string }> = {
        en: { title: 'File Explorer', comingSoon: 'File explorer — coming soon.' },
        es: { title: 'Explorador de Archivos', comingSoon: 'Explorador de archivos — próximamente.' },
        fr: { title: 'Explorateur de Fichiers', comingSoon: 'Explorateur de fichiers — bientôt disponible.' },
        de: { title: 'Datei-Explorer', comingSoon: 'Datei-Explorer — bald verfügbar.' },
    }

    const t = LABELS[language]

    return (
        <div className="EFB-box EFB-animate">
            <h1 className="page-title">{t.title}</h1>
            <p style={{ textAlign: 'center', marginTop: 12 }}>{t.comingSoon}</p>
        </div>
    )
}