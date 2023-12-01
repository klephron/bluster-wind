import { BrowserRouter } from "react-router-dom";
import AppRouter from "./router/AppRouter.tsx";
import { ErrorBoundary } from "@shared/ui/components/ErrorBoundary";

const App = () => {
  return (
    <ErrorBoundary>
      <BrowserRouter>
        <AppRouter />
      </BrowserRouter>
    </ErrorBoundary>
  );
};
export default App;
