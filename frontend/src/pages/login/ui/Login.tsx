import { useProfileInfoStore } from "@entities/profile";
import { LoginForm } from "@features/loginForm/ui/LoginForm";
import { RouteParams, RoutePaths } from "@shared/config";
import Button from "@shared/ui/components/Button/Button";
import { observer } from "mobx-react-lite";
import { useEffect } from "react";
import { useNavigate } from "react-router-dom";

export const Login = observer(() => {
  const { user } = useProfileInfoStore();
  const navigate = useNavigate();

  useEffect(() => {
    if (user?.username) {
      navigate(RoutePaths.user.replace(RouteParams.USERNAME, user.username));
    }
  }, [user]);

  return (
    <div className="flex flex-col gap-8 items-center">
      <div className="flex flex-col gap-3 items-center">
        <h2 className="font-bold">Вход в ваш аккаунт</h2>
        <p>Заполните данные указанные ниже</p>
      </div>
      <LoginForm />
      <Button theme="secondary" className="!bg-[transparent] rounded-none border-b-2 border-b-elements">
        Восстановить пароль
      </Button>
      <Button theme="secondary" onClick={() => navigate(RoutePaths.register)}>
        Зарегистрироваться
      </Button>
    </div>
  );
});
