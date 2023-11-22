import Button from "../shared/ui/components/Button/Button.tsx";
import TextField from "../shared/ui/components/TextField/TextField.tsx";
import TagGroup from "../shared/ui/components/TagGroup/TagGroup.tsx";
const App = () => {

  return (
    <div>
      <Button theme="primary">
        123
      </Button>
      <br /><br /><br />
      <TextField placeholder="Ваш номер телефона"/>
      <br /><br /><br />
      <TagGroup labelName={"Любимые тэги"} tags={["#Одежда", "#Свидание", "#ВзаимоПомощь", ]}></TagGroup>
      <br /><br /><br />
      <TagGroup labelName={"Тэги поста"} tags={["#Одежда", "#Свидание ", "#ВзаимоПомощь", "#Свидание ", "#ВзаимоПомощь"]}></TagGroup>

    </div>
  );
};

export default App;