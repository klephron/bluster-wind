import React from "react";
import classNames from "classnames"

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
    buttonType: "primary" | "secondary";
}

const Button: React.FC<ButtonProps> = ({buttonType, children, ...props }) => {
    const styles = {
        "primary": "bg-elements text-base2",
        "secondary": "bg-round text-base1"
    }
    return (
      <button {...props} className={classNames("w-48 h-10 rounded", styles[buttonType])}>
          {children}
      </button>
    );
};

export default Button;