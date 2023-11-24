import { BrowserRouter } from "react-router-dom";
import AppRouter from "./router/AppRouter.tsx";

const App = () => {
  return (
    <BrowserRouter>
      <AppRouter />
    </BrowserRouter>
  );
};
export default App;
