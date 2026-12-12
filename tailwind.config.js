/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class',
  content: ['./templates/**/*.tpl', './resources/src/**/*.{js,vue}'],
  theme: {
    extend: {
      colors: {
        'maroon-950': '#24050B',
        'maroon-900': '#3D0A14',
        'maroon-800': '#5A101E',
        'maroon-700': '#7A1629',
        'gold-300': '#F3E5AB',
        'gold-400': '#E5C158',
        'gold-500': '#D4AF37',
        'gold-600': '#AA820A',
        'ivory-50': '#FAF9F6',
        'surface-white': '#FFFFFF',
        'ink-900': '#1A1617',
        'ink-600': '#574E50',
        'border-subtle': '#EAE3E4',
      },
      fontFamily: {
        display: ['"Plus Jakarta Sans"', 'Inter', 'sans-serif'],
        body: ['"Inter"', 'system-ui', 'sans-serif'],
        arabic: ['"Amiri"', 'serif'],
      },
      fontSize: {
        'display-lg': ['56px', { lineHeight: '62px', letterSpacing: '-1.2px', fontWeight: '800' }],
        'display-lg-mobile': ['32px', { lineHeight: '38px', letterSpacing: '-0.5px', fontWeight: '800' }],
        'headline-md': ['24px', { lineHeight: '30px', letterSpacing: '-0.25px', fontWeight: '700' }],
        'headline-sm': ['18px', { lineHeight: '24px', letterSpacing: '0px', fontWeight: '700' }],
        'body-lg': ['16px', { lineHeight: '26px', letterSpacing: '0px', fontWeight: '400' }],
        'body-md': ['14px', { lineHeight: '22px', letterSpacing: '0px', fontWeight: '400' }],
        'body-sm': ['12px', { lineHeight: '18px', letterSpacing: '0.1px', fontWeight: '400' }],
        'label-lg': ['14px', { lineHeight: '20px', letterSpacing: '0.2px', fontWeight: '600' }],
        'label-md': ['12px', { lineHeight: '16px', letterSpacing: '0.4px', fontWeight: '600' }],
        'label-sm': ['11px', { lineHeight: '14px', letterSpacing: '0.6px', fontWeight: '600' }],
        'arabic-accent': ['20px', { lineHeight: '32px', letterSpacing: '0px', fontWeight: '700' }],
      },
      boxShadow: {
        'card-royal': '0 4px 20px -2px rgba(61, 10, 20, 0.06)',
        'gold-glow': '0 0 28px -4px rgba(212, 175, 55, 0.35)',
      },
      borderRadius: {
        sm: '4px',
        DEFAULT: '8px',
        md: '12px',
        lg: '16px',
        xl: '24px',
      },
    },
  },
  plugins: [],
};
