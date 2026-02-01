import { useProfileInfoStore } from "@entities/profile";
import { RegistrationForm } from "@features/registrationForm/ui/RegistrationForm";
import { RouteParams, RoutePaths } from "@shared/config";
import { observer } from "mobx-react-lite";
import { useEffect } from "react";
import { useNavigate } from "react-router-dom";

export const Register = observer(() => {
  const { user } = useProfileInfoStore();
  const navigate = useNavigate();

  useEffect(() => {
    if (user?.username) {
      navigate(RoutePaths.user.replace(RouteParams.USERNAME, user.username));
    }
  }, [user]);

  return (
    <div className="flex flex-col items-center gap-8">
      <div className="text-center">
        <p>Регистрация</p>
        <p className="font-bold">Базовые параметры</p>
        <p className="text-sm">Зарегистрируйте аккаунт и наслаждайтесь!</p>
      </div>
      <RegistrationForm />
    </div>
  );
});
