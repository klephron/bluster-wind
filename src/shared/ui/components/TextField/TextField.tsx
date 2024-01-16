import classNames from "classnames";
import React from "react";

interface TextFieldProps {
  inputProps?: React.HTMLProps<HTMLInputElement>;
}

const TextField = ({ inputProps }: TextFieldProps) => {
  const { className, ...props } = inputProps || {};
  return (
    <input
      className={classNames(
        "p-2 pl-3 w-72 h-9 rounded-md border-solid border-2 border-stroke text-sm leading-10 font-normal text-base1 placeholder-additional focus:outline-none focus:border-mood4",
        className,
      )}
      {...props}
    />
  );
};

export default TextField;
