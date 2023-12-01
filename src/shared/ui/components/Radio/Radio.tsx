import { InputHTMLAttributes, ReactNode } from "react";
import classNames from "classnames";

interface RadioInputProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "type"> {
  label: ReactNode;
}

const RadioInput = ({ checked, name, label, onChange, value, className, ...props }: RadioInputProps) => {
  return (
    <div>
      <label
        className="
              cursor-pointer
              flex
              gap-2
              items-center
              pl-2.5
              w-32
              h-8
              border-solid
              border-2
              border-stroke
              rounded
           "
      >
        <input
          name={name}
          type="radio"
          className={classNames(
            "appearance-none rounded-full w-4 h-4",
            checked ? "bg-elements" : "bg-stroke",
            className,
          )}
          value={value}
          checked={checked}
          onChange={e => onChange?.(e)}
          {...props}
        />
        {label}
      </label>
    </div>
  );
};
export default RadioInput;
