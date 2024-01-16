interface TagGroupProps {
  labelName: string;
  tags: Array<string>;
}

const TagGroup = ({ labelName, tags }: TagGroupProps) => {
  return (
    <div className="flex flex-col gap-2.5">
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
