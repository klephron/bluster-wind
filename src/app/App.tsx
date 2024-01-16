import { BrowserRouter } from "react-router-dom";
import AppRouter from "./router/AppRouter.tsx";
import { ErrorBoundary } from "@shared/ui/components/ErrorBoundary";
import { ProfileInfoProvider } from "@entities/profile/index.ts";

const App = () => {
  return (
    <ErrorBoundary>
      <BrowserRouter>
        <ProfileInfoProvider>
          <AppRouter />
        </ProfileInfoProvider>
      </BrowserRouter>
    </ErrorBoundary>
  );
};
export default App;
