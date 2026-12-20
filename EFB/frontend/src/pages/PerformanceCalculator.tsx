import '../index.css'

export default function PerformanceCalculatorPage({ language }: { language: 'en' | 'es' | 'fr' | 'de' }) {
    const LABELS: Record<'en' | 'es' | 'fr' | 'de', { title: string; comingSoon: string }> = {
        en: { title: 'Performance Calculator', comingSoon: 'Performance calculator — calculations coming soon.' },
        es: { title: 'Calculadora de Rendimiento', comingSoon: 'Calculadora de rendimiento — cálculos pronto disponibles.' },
        fr: { title: 'Calculateur de Performance', comingSoon: 'Calculateur de performance — calculs bientôt disponibles.' },
        de: { title: 'Leistungsrechner', comingSoon: 'Leistungsrechner — Berechnungen bald verfügbar.' },
    }

    const t = LABELS[language]

    return (
        <div className="EFB-box EFB-animate">
            <h1 className="page-title">{t.title}</h1>
            <p style={{ textAlign: 'center', marginTop: 12 }}>{t.comingSoon}</p>
        </div>
    )
}
