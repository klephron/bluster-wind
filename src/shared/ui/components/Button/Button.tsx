import React from "react";
import classNames from "classnames"


interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
    text: string;
    buttonType: "primary" | "secondary";
    onClick: () => void;
}


const Button: React.FC<ButtonProps> = ({ text, buttonType, ...props }) => {
    const styles = {
        "primary": "bg-elements text-base2",
        "secondary": "bg-round text-base1"
    }
    return (
      <button {...props} className={classNames("w-48 h-10 rounded", styles[buttonType])}>
          {text}
      </button>
    );
};

export default Button;
