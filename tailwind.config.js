/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          50: '#e6f7f9',
          100: '#b3e5eb',
          200: '#80d3dd',
          300: '#4dc1cf',
          400: '#1aafc1',
          500: '#0e9aa7', // Main teal-green (BNSF primary)
          600: '#0997a5', // Darker teal-green
          700: '#087a85',
          800: '#065d65',
          900: '#044045',
        },
        'dark-green': '#0b6b63',
        'accent-green': '#7dbb6b', // BNSF accent green
        'accent-green-dark': '#5a9a4a',
        'light-green': '#f0f8f0', // Very light green background matching logo
        'footer-navy': '#0b3650', // Dark blue-gray for footer
        'hero-teal': '#0e9aa7', // Dark teal-green for hero sections
        muted: '#6b6f76',
        'text-dark': '#1f2937',
        'text-light': '#6b7280',
        'bg-hero': '#0e9aa7', // Hero background teal-green
      },
      fontFamily: {
        heading: ['Montserrat', 'sans-serif'],
        body: ['Inter', 'sans-serif'],
      },
      backgroundImage: {
        'gradient-hero': 'linear-gradient(135deg, #0e9aa7 0%, #0997a5 50%, #0b6b63 100%)',
        'gradient-primary': 'linear-gradient(135deg, #0e9aa7 0%, #7dbb6b 100%)',
      },
    },
  },
  plugins: [],
}
