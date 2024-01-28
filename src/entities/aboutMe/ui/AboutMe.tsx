interface AboutMeProps {
  about: string;
}

export const AboutMe = ({ about }: AboutMeProps) => {
  const maxTextLength = 170;
  return (
    <div className="w-80 text-sm px-3.5 py-4">
      <h3 className="text-base1">Обо мне</h3>
      <div className="text-textPrimary pt-2">{about.slice(0, maxTextLength)}</div>
    </div>
  );
};
