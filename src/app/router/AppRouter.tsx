import { Login } from "@pages/login";
import { Register } from "@pages/register";
import { UserPage } from "@pages/user";
import { AppRoutes, RoutePaths } from "@shared/config";
import { Route, Routes, RouteProps } from "react-router-dom";

const routes: Record<AppRoutes, RouteProps> = {
  [AppRoutes.USER]: {
    path: RoutePaths.user,
    element: <UserPage />,
  },
  [AppRoutes.REGISTER]: {
    path: RoutePaths.register,
    element: <Register />,
  },
  [AppRoutes.LOGIN]: {
    path: RoutePaths.login,
    element: <Login />,
  },
  [AppRoutes.CREATE_POLL]: {
    path: RoutePaths.createPoll,
    element: <>Poll creation page</>,
  },
  [AppRoutes.FEED]: {
    path: RoutePaths.feed,
    element: <>Feed</>,
  },
  [AppRoutes.POST]: {
    path: RoutePaths.post,
    element: <>Post page</>,
  },
  [AppRoutes.COMMENTS]: {
    path: RoutePaths.comments,
    element: <>Comments page</>,
  },
  [AppRoutes.NOT_FOUND]: {
    path: RoutePaths.notFound,
    element: <>404 not found</>,
  },
};

export default function AppRouter() {
  return (
    <Routes>
      {Object.values(routes).map(({ path, element }) => (
        <Route key={path} path={path} element={element} />
      ))}
    </Routes>
  );
}
