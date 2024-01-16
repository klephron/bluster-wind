// Перечисление роутов
export enum AppRoutes {
  USER = "user",
  REGISTER = "register",
  LOGIN = "login",
  CREATE_POLL = "createPoll",
  FEED = "feed",
  POST = "post",
  COMMENTS = "comments",
  NOT_FOUND = "notFound",
}

// Перечисление параметров предлагаю
// использовать чтобы не хардкодить шаблонную строку,
// а так же ссылаться на RoutePaths и c помощью
// метода replace менять на параметр сущности.
// Пример:
// RoutePaths.user.replace(RouteParams.USERNAME, username)
export enum RouteParams {
  POST_ID = ":id",
  USERNAME = ":username",
}

export const RoutePaths: Record<AppRoutes, string> = {
  // Будем отрисовывать профиль в зависимости от параметра.
  // Если на беке не найдётся юзер, то кинем на 404.
  [AppRoutes.USER]: "/user/" + RouteParams.USERNAME,
  [AppRoutes.REGISTER]: "/register",
  [AppRoutes.LOGIN]: "/login",
  [AppRoutes.CREATE_POLL]: "/create_poll",
  [AppRoutes.FEED]: "/feed",
  [AppRoutes.POST]: "/post/" + RouteParams.POST_ID,
  [AppRoutes.COMMENTS]: "/comments",
  [AppRoutes.NOT_FOUND]: "*",
};
