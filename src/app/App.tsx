import Button from "../shared/ui/components/Button/Button.tsx";
import TextField from "../shared/ui/components/TextField/TextField.tsx";
import Tags from "../shared/ui/components/Tags/Tags.tsx";
const App = () => {

  return (
    <div>
      <Button theme="primary">
        123
      </Button>
      <br /><br /><br />
      <TextField placeholder="Ваш номер телефона"/>
      <br /><br /><br />
      <Tags labelName={"Любимые тэги"} tags={["#Одежда", "#Свидание", "#ВзаимоПомощь", ]}></Tags>
      <br /><br /><br />
      <Tags labelName={"Тэги поста"} tags={["#Одежда", "#Свидание ", "#ВзаимоПомощь", "#Свидание ", "#ВзаимоПомощь"]}></Tags>

    </div>
  );
};

export default App;