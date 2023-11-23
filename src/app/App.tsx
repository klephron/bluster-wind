import Button from "../shared/ui/components/Button/Button.tsx";
import TextField from "../shared/ui/components/TextField/TextField.tsx";
import RadioInput from "../shared/ui/components/Radio/Radio.tsx";
import { useState } from "react";
import TagGroup from "../shared/ui/components/TagGroup/TagGroup.tsx";
const App = () => {
  const genders = [
    { value: "woman", label: "Женский" },
    { value: "man", label: "Мужской" },
    { value: "other", label: "Другое" },
  ];
  const [gender, setGender] = useState(genders[0].value);

  return (
    <div>
      <Button theme="primary">123</Button>
      <br />
      <br />
      <br />
      <TextField placeholder="Ваш номер телефона" />
      <br />
      <br />
      <br />
      <div className="flex flex-col gap-1">
        {genders.map(({ value, label }) => (
          <RadioInput
            key={value}
            label={label}
            checked={gender === value}
            onChange={e => setGender(e.target.value)}
            value={value}
            name="gender"
          />
        ))}
      </div>
      <br />
      <br />
      <br />
      <TagGroup labelName={"Любимые тэги"} tags={["Одежда", "Свидание", "ВзаимоПомощь"]}></TagGroup>
      <br />
      <br />
      <br />
      <TagGroup
        labelName={"Тэги поста"}
        tags={["Одежда", "Свидание ", "ВзаимоПомощь", "Свидание ", "ВзаимоПомощь"]}
      ></TagGroup>
    </div>
  );
};
export default App;
