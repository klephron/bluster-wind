import classNames from "classnames";
import { ButtonHTMLAttributes } from "react";

interface FABProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  theme?: "primary" | "secondary";
}

export const FAB = ({ theme = "primary", children, className, ...props }: FABProps) => {
  const themedClasses = { primary: "bg-elements", secondary: "bg-stroke" };

  return (
    <button className={classNames("w-7 h-7 rounded-md p-2", themedClasses[theme], className)} {...props}>
      {children}
    </button>
  );
};
