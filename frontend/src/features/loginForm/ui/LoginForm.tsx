import { useProfileInfoStore } from "@entities/profile";
import { RouteParams, RoutePaths } from "@shared/config";
import Button from "@shared/ui/components/Button/Button";
import TextField from "@shared/ui/components/TextField/TextField";
import { useForm } from "react-hook-form";
import { useNavigate } from "react-router-dom";

type LoginFields = {
  username: string;
  password: string;
};

export const LoginForm = () => {
  const { login } = useProfileInfoStore();
  const navigate = useNavigate();

  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm<LoginFields>();

  const handleLoginSubmit = async (credentials: LoginFields) => {
    login(credentials).then(success => {
      if (!success) {
        return;
      }
      navigate(RoutePaths.user.replace(RouteParams.USERNAME, credentials.username));
    });
  };

  return (
    <form onSubmit={handleSubmit(handleLoginSubmit)} className="flex flex-col items-center gap-2">
      <TextField inputProps={{ placeholder: "Ник", ...register("username", { required: true }) }} />
      <TextField
        inputProps={{ placeholder: "Пароль", type: "password", ...register("password", { required: true }) }}
      />
      <Button theme="primary" type="submit">
        Войти
      </Button>
    </form>
  );
};
