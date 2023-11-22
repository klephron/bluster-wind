import React from "react";


interface Tags {
  labelName: string,
  tags: Array<string>;
}

const Tags: React.FC<Tags> = ({labelName, tags}) => {
  return (
    <>
      <label className="block mb-2.5">{labelName}</label>
      <p
        className="
          inline-block
          border-2
          border-stroke
          rounded-lg
          py-2.5
          px-2
        "
      >
        {tags.join(" ")}
      </p>
    </>
  )
}

export default Tags;
