import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import LanguageDetector from 'i18next-browser-languagedetector';

i18n
  .use(LanguageDetector)
  .use(initReactI18next)
  .init({
    fallbackLng: 'fr', // اللغة الافتراضية - فرنسية حيت فندق في المغرب
    supportedLngs: ['ar', 'fr', 'es'],
    interpolation: { escapeValue: false },
    resources: {
      fr: {
        translation: {
          welcome: "Bienvenue à l'Hôtel Aman",
          subtitle: "Découvrez le luxe au cœur de Marchica",
          explore: "Explorer nos chambres",
          rooms: "Chambres",
          events: "Événements",
          about: "À propos",
          book: "Réserver"
        }
      },
      ar: {
        translation: {
          welcome: "مرحباً بكم في فندق أمان",
          subtitle: "اكتشفوا الفخامة في قلب مارشيكا",
          explore: "اكتشف غرفنا",
          rooms: "الغرف",
          events: "الفعاليات",
          about: "من نحن",
          book: "احجز الآن"
        }
      },
      es: {
        translation: {
          welcome: "Bienvenido al Hotel Aman",
          subtitle: "Descubre el lujo en el corazón de Marchica",
          explore: "Explorar nuestras habitaciones",
          rooms: "Habitaciones",
          events: "Eventos",
          about: "Nosotros",
          book: "Reservar"
        }
      }
    }
  });

export default i18n;