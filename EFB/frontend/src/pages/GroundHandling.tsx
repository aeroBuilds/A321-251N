import '../index.css'
import { datarefPoller, setDataref } from '../dataref'
import { useEffect, useState } from 'react'

interface DatarefDef {
    name: string
    label: string
    writable: boolean
}

const DATAREFS: DatarefDef[] = [
    { name: 'sim/cockpit2/controls/parking_brake_ratio', label: 'Parking brake', writable: true },
    { name: 'sim/cockpit/switches/catering_truck_connected', label: 'Catering', writable: true },
    { name: 'sim/cockpit/switches/air_start_unit', label: 'ASU', writable: true },
    { name: 'sim/cockpit/electrical/gpu_connected_ratio', label: 'GPU', writable: true },
    { name: 'sim/cockpit/switches/jetway_drive_ratio', label: 'Jetway', writable: true },
    // Ground speed (read-only), chocks (array), BetterPushback (command) omitted
]

export default function GroundHandlingPage({ language }: { language: 'en' | 'es' | 'fr' | 'de' }) {
    const LABELS: Record<'en' | 'es' | 'fr' | 'de', { title: string; comingSoon: string }> = {
        en: { title: 'Ground Handling', comingSoon: 'Ground handling page — services coming soon.' },
        es: { title: 'Manejo en Tierra', comingSoon: 'Página de manejo en tierra — servicios pronto disponibles.' },
        fr: { title: 'Handling au Sol', comingSoon: 'Page de handling au sol — services bientôt disponibles.' },
        de: { title: 'Bodenabfertigung', comingSoon: 'Seite für Bodenabfertigung — Dienstleistungen bald verfügbar.' },
    }

    const t = LABELS[language]

    const [values, setValues] = useState<Record<string, number | null>>(() =>
        Object.fromEntries(DATAREFS.map(({ name }) => [name, null]))
    )

    const [toggles, setToggles] = useState<Record<string, boolean>>(() =>
        Object.fromEntries(DATAREFS.map(({ name }) => [name, false]))
    )

    const toggleDataref = async (name: string, checked: boolean) => {
        setToggles((prev) => ({ ...prev, [name]: checked }))
        await setDataref(name, checked ? 1 : 0)
    }

    interface ToggleSwitchProps {
        checked: boolean
        onChange: (checked: boolean) => void
        label: string
    }

    function ToggleSwitch({ checked, onChange, label }: ToggleSwitchProps) {
        return (
            <label className="toggle-wrapper">
                <span className="toggle-label">{label}</span>
                <button
                    type="button"
                    role="switch"
                    aria-checked={checked}
                    onClick={() => onChange(!checked)}
                    className={`toggle-track ${checked ? 'is-checked' : ''}`}
                >
                    <span className="toggle-thumb" />
                </button>
            </label>
        )
    }

    useEffect(() => {
        const subs = DATAREFS.map((d) =>
            datarefPoller.subscribe(d.name, (value) => {
                setValues((prev) => ({ ...prev, [d.name]: value }))
                setToggles((prev) => ({ ...prev, [d.name]: value === 1 }))
            })
        )
        DATAREFS.forEach((d) => datarefPoller.add(d.name, 2000))
        return () => {
            subs.forEach((unsub) => unsub())
            DATAREFS.forEach((d) => datarefPoller.remove(d.name))
        }
    }, [])

    return (
        <div className="EFB-box EFB-animate" style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>
            <h1 className="page-title">{t.title}</h1>
            <p style={{ textAlign: 'center', marginTop: 12 }}>{t.comingSoon}</p>
            <div className="EFB-settings-list" style={{ flex: 1, overflow: 'auto' }}>
                {DATAREFS.map((d) => (
                    d.writable ? (
                        <ToggleSwitch
                            key={d.name}
                            checked={toggles[d.name] ?? false}
                            onChange={(checked) => toggleDataref(d.name, checked)}
                            label={`${d.label}: ${typeof values[d.name] === 'number' && Number.isFinite(values[d.name])
                                ? values[d.name]!.toFixed(0)
                                : 'N/A'}`}
                        />
                    ) : (
                        <div key={d.name} className="toggle-wrapper" style={{ opacity: 0.6 }}>
                            <span className="toggle-label">{d.label}: {typeof values[d.name] === 'number' && Number.isFinite(values[d.name])
                                ? values[d.name]!.toFixed(0)
                                : 'N/A'}</span>
                            <span style={{ fontSize: '0.8rem', color: 'var(--EFB-fg-dim)' }}>(read-only)</span>
                        </div>
                    )
                ))}
            </div>
        </div>
    )
}