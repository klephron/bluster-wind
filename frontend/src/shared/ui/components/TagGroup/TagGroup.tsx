import { KeyboardEvent, useState } from "react";
import TextField from "@shared/ui/components/TextField/TextField.tsx";
import classNames from "classnames";


interface TagGroupProps {
  label: string;
  tags?: string[];
  editable?: boolean;
  className?: string;
}

const TagGroup = ({ label, tags = [], editable = false }: TagGroupProps) => {
  const [currentTags, setCurrentTags] = useState(tags);
  const handleTagAdd = (event: KeyboardEvent<HTMLInputElement>) => {
    if (event.code !== "Enter") {
      return;
    }
    const { target }: any = event;
    const newTag: string = target.value.replaceAll(" ", "");
    setCurrentTags([...currentTags, newTag]);
    target.value = "";
  };

  const handleDeleteTag = (tagIndex: number) => {
    console.log(tagIndex, "tagindex");
    currentTags.splice(tagIndex, 1);
    setCurrentTags([...currentTags]);
  };

  return (
    <div className={classNames("w-80 text-sm", className)}>
      <label className="block my-1">{label}</label>
      <div className="rounded-lg border border-stroke p-3 flex flex-col gap-y-3">
        <div className="flex flex-wrap justify-between rounded-lg gap-y-3">
          {currentTags?.map((tag, idx) => {
            return (
              <div className="border rounded-md px-2 py-1" key={idx}>
                #{tag}
                {editable && (
                  <button onClick={() => handleDeleteTag(idx)} className="pl-4" type="button">
                    x
                  </button>
                )}
              </div>
            );
          })}
        </div>
        {editable && <TextField inputProps={{onKeyUp: handleTagAdd}}/>}
      </div>
    </div>
  );
};

export default TagGroup;
