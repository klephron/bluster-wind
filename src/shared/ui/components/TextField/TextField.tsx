import React from "react";

const TextField = (props: React.HTMLProps<HTMLInputElement>) => {
  return (
    <input
      className="
        pl-3
        w-72
        h-9
        rounded-md
        border-solid
        border-2
        border-stroke
        text-sm
        font-normal
        text-base1
        placeholder-additional
        focus:outline-none
        focus:border-0
        focus:ring-2
        focus:ring-mood4
        "
      {...props}
    />
  );
};

export default TextField;
