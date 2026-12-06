import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import LanguageDetector from 'i18next-browser-languagedetector';

i18n
  .use(LanguageDetector)
  .use(initReactI18next)
  .init({
    fallbackLng: 'fr',
    interpolation: { escapeValue: false },
    resources: {
      ar: {
        translation: {
          home: "الرئيسية",
          rooms: "الغرف",
          signin: "تسجيل الدخول",
          welcome: "مرحبا بك في فندق أمان"
        }
      },
      fr: {
        translation: {
          home: "Accueil",
          rooms: "Chambres",
          signin: "Se connecter",
          welcome: "Bienvenue à Aman Hotel"
        }
      },
      es: {
        translation: {
          home: "Inicio",
          rooms: "Habitaciones",
          signin: "Iniciar sesión",
          welcome: "Bienvenido a Aman Hotel"
        }
      }
    }
  });

export default i18n;