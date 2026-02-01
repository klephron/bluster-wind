import { BrowserRouter } from "react-router-dom";
import AppRouter from "./router/AppRouter.tsx";
import { ErrorBoundary } from "@shared/ui/components/ErrorBoundary";
import { ProfileInfoProvider } from "@entities/profile/index.ts";
import { Header } from "@widgets/Header/Header.tsx";

const App = () => {
  return (
    <ErrorBoundary>
      <BrowserRouter>
        <ProfileInfoProvider>
          <Header />
          <main className="p-10 h-full">
            <AppRouter />
          </main>
        </ProfileInfoProvider>
      </BrowserRouter>
    </ErrorBoundary>
  );
};
export default App;
