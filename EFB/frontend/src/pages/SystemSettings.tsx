import '../index.css'

import { HugeiconsIcon, type IconSvgElement } from '@hugeicons/react'
import { ArrowLeft01Icon, Settings01Icon, GlobeIcon } from '@hugeicons/core-free-icons'

type Language = 'en' | 'es' | 'fr' | 'de'

const LANGUAGE_LABELS: Record<Language, string> = {
    en: 'English (US)',
    es: 'Español (EE. UU.)',
    fr: 'Anglais (États-Unis)',
    de: 'Englisch (USA)',
}

const TRANSLATIONS: Record<Language, { title: string; wifi: string; bluetooth: string; airplane: string; night: string; brightness: string; volume: string; language: string; about: string; version: string }> = {
    en: {
        title: 'System Settings',
        wifi: 'Wi-Fi',
        bluetooth: 'Bluetooth',
        airplane: 'Airplane Mode',
        night: 'Dark Mode',
        brightness: 'Brightness',
        volume: 'Volume',
        language: 'Language',
        about: 'About',
        version: 'Zombie EFB v2.0',
    },
    es: {
        title: 'Configuración del Sistema',
        wifi: 'Wi-Fi',
        bluetooth: 'Bluetooth',
        airplane: 'Modo Avión',
        night: 'Modo Nocturno',
        brightness: 'Brillo',
        volume: 'Volumen',
        language: 'Idioma',
        about: 'Acerca de',
        version: 'Zombie EFB v2.0',
    },
    fr: {
        title: 'Paramètres Système',
        wifi: 'Wi-Fi',
        bluetooth: 'Bluetooth',
        airplane: 'Mode Avion',
        night: 'Mode Nuit',
        brightness: 'Luminosité',
        volume: 'Volume',
        language: 'Langue',
        about: 'À propos',
        version: 'Zombie EFB v2.0',
    },
    de: {
        title: 'Systemeinstellungen',
        wifi: 'Wi-Fi',
        bluetooth: 'Bluetooth',
        airplane: 'Flugmodus',
        night: 'Nachtmodus',
        brightness: 'Helligkeit',
        volume: 'Lautstärke',
        language: 'Sprache',
        about: 'Über',
        version: 'Zombie EFB v2.0',
    },
}

interface ToggleSwitchProps {
    checked: boolean
    onChange: (checked: boolean) => void
    label: string
}

export function ToggleSwitch({ checked, onChange, label }: ToggleSwitchProps) {
    return (
        <label className="toggle-wrapper">
            <span className="toggle-label">{label}</span>
            <button
                type="button"
                role="switch"
                aria-checked={checked}
                onClick={() => onChange(!checked)}
                className={`toggle-track settings-toggle-track ${checked ? 'is-checked' : ''}`}
            >
                <span className="toggle-thumb settings-toggle-thumb" />
            </button>
        </label>
    )
}

interface SliderProps {
    label: string
    value: number
    onChange: (value: number) => void
}

export function Slider({ label, value, onChange }: SliderProps) {
    return (
        <div className="slider-wrapper">
            <span className="slider-label">{label}</span>
            <input
                type="range"
                min={0}
                max={100}
                step={1}
                value={value}
                onChange={(e): void => onChange(Number(e.target.value))}
            />
            <span className="slider-value">{value}%</span>
        </div>
    )
}

interface SettingsRowProps {
    label: string
    value: string
    icon: IconSvgElement
    onPress?: () => void
}

export function SettingsRow({ label, value, icon, onPress }: SettingsRowProps) {
    return (
        <button type="button" className="settings-row" onClick={onPress} aria-label={label}>
            <div className="settings-row-content">
                <HugeiconsIcon icon={icon} size={16} color="currentColor" strokeWidth={2} />
                <span className="settings-row-label">{label}</span>
            </div>
            <span className="settings-row-value">{value}</span>
            <HugeiconsIcon icon={ArrowLeft01Icon} size={14} color="currentColor" strokeWidth={2} className="settings-row-chevron" />
        </button>
    )
}

interface SystemSettingsPageProps {
    wifi: boolean
    setWifi: (checked: boolean) => void
    bluetooth: boolean
    setBluetooth: (checked: boolean) => void
    nightMode: boolean
    setNightMode: (checked: boolean) => void
    brightness: number
    setBrightness: (value: number) => void
    volume: number
    setVolume: (value: number) => void
    airplaneMode: boolean
    setAirplaneMode: (checked: boolean) => void
    language: Language
    setLanguage: () => void
}

export default function SystemSettingsPage({
    wifi,
    setWifi,
    bluetooth,
    setBluetooth,
    nightMode,
    setNightMode,
    brightness,
    setBrightness,
    volume,
    setVolume,
    airplaneMode,
    setAirplaneMode,
    language,
    setLanguage,
}: SystemSettingsPageProps) {
    const t = TRANSLATIONS[language]

    return (
        <div className="EFB-box EFB-animate">
            <h1 className="page-title">{t.title}</h1>

            <div className="EFB-settings-list">
                <ToggleSwitch label={t.wifi} checked={wifi} onChange={setWifi} />
                <ToggleSwitch label={t.bluetooth} checked={bluetooth} onChange={setBluetooth} />
                <ToggleSwitch label={t.airplane} checked={airplaneMode} onChange={setAirplaneMode} />
                <ToggleSwitch label={t.night} checked={nightMode} onChange={setNightMode} />
                <Slider label={t.brightness} value={brightness} onChange={setBrightness} />
                <Slider label={t.volume} value={volume} onChange={setVolume} />
                <SettingsRow label={t.language} value={LANGUAGE_LABELS[language]} icon={GlobeIcon} onPress={setLanguage} />
                <SettingsRow label={t.about} value={t.version} icon={Settings01Icon} />
            </div>
        </div>
    )
}
