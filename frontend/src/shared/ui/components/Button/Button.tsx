import React from "react";
import classNames from "classnames";

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  theme?: "primary" | "secondary";
}

const Button = ({ theme = "primary", children, className, ...props }: ButtonProps) => {
  const themeClasses = {
    primary: "bg-elements text-base2",
    secondary: "bg-stroke text-base1",
  };
  return (
    <button {...props} className={classNames("w-48 h-10 rounded", themeClasses[theme], className)}>
      {children}
    </button>
  );
};

export default Button;
