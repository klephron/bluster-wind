import { InputHTMLAttributes, ReactNode } from "react";
import classNames from "classnames";

interface RadioInputProps {
  radioProps: Omit<InputHTMLAttributes<HTMLInputElement>, "type">;
  label: ReactNode;
}

const RadioInput = ({ radioProps, label }: RadioInputProps) => {
  const { className, checked, ...props } = radioProps;
  return (
    <div>
      <label
        className="
              cursor-pointer
              flex
              gap-2
              items-center
              py-2
              px-3
              border-solid
              border
              border-stroke
              rounded
              text-sm
           "
      >
        <input
          type="radio"
          className={classNames(
            "appearance-none rounded-full cursor-pointer w-4 h-4",
            checked ? "bg-elements" : "bg-stroke",
            className,
          )}
          checked={checked}
          {...props}
        />
        {label}
      </label>
    </div>
  );
};
export default RadioInput;
