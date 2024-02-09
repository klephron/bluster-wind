import classNames from "classnames";

interface TagGroupProps {
  labelName: string;
  tags: Array<string>;
  className?: string;
}

const TagGroup = ({ labelName, tags, className }: TagGroupProps) => {
  return (
    <div className={classNames("flex flex-col gap-2.5", className)}>
      <label>{labelName}</label>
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
        {tags.map(tag => "#" + tag).join(" ")}
      </p>
    </div>
  );
};

export default TagGroup;
