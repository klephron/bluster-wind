import { FC } from "react";


interface TagGroupProps {
  labelName: string,
  tags: Array<string>;
}

const TagGroup: FC<TagGroupProps> = ({labelName, tags}) => {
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

export default TagGroup;
