/** @type {import('tailwindcss').Config} */
import defaultTheme from "tailwindcss/defaultTheme";

export default {
  content: ["./src/**/*.{js,jsx,ts,tsx}"],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Evolventa"', ...defaultTheme.fontFamily.sans],
      },
    },
    colors: {
      base1: "#000000",
      base2: "#FFFFFF",
      elements: "#D9494C",
      mood1: "#3AA845",
      mood2: "#FFD52B",
      mood3: "#A1C3DC",
      mood4: "#F89787",
      additional: "#BCBCBC",
      stroke: "#E7E7E7",
      softGreen: "#BAE1BE",
      textPrimary: "#363636",
    },
  },
  plugins: [],
};
