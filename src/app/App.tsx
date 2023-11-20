import Button from "../shared/ui/components/Button/Button.tsx";
import TextField from "../shared/ui/components/TextField/TextField.tsx";

const App = () => {

  return (
    <div>
      <Button buttonType="primary">
        123
      </Button>
      <br /><br /><br />
      <TextField placeholder="Ваш номер телефона"/>
    </div>
  );
};

export default App;