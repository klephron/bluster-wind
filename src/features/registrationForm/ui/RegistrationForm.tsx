import { RegisterRequestSexEnum } from "@shared/api/generatedApi";
import { api } from "@shared/api/initApi";
import { RoutePaths } from "@shared/config";
import Button from "@shared/ui/components/Button/Button";
import RadioInput from "@shared/ui/components/Radio/Radio";
import TextField from "@shared/ui/components/TextField/TextField";
import { parse } from "date-fns";
import { useForm } from "react-hook-form";
import { useNavigate } from "react-router-dom";

type RegistrationFields = {
  phone: string;
  username: string;
  birthDate: string;
  location: string;
  sex: RegisterRequestSexEnum;
  password: string;
  passwordRepeat: string;
};

export const RegistrationForm = () => {
  const navigate = useNavigate();

  const {
    register,
    watch,
    handleSubmit,
    formState: { errors },
  } = useForm<RegistrationFields>({ defaultValues: { sex: RegisterRequestSexEnum.Female } });

  const selectedGender = watch("sex");
  const password = watch("password");

  const requiredMessage = "Заполнены не все поля";

  const handleRegister = async (data: RegistrationFields) => {
    // ? Пока хз как нормально сделать ввод даты, поэтому пока оставил старый формат от сервера.
    data.birthDate = parse(data.birthDate, "yyyy-MM-dd", new Date()).toISOString();

    // TODO в идеале нужен стор, который будет держать в себе общие действия типа регистрации, логина, выхода из аккаунта и т.д.
    await api.register(data);
    navigate(RoutePaths.login);
  };

  return (
    <form
      className="flex flex-col gap-2"
      onSubmit={handleSubmit(handleRegister)}
      onError={e => console.log("error", e)}
    >
      <TextField
        inputProps={{ placeholder: "Ваш номер телефона", ...register("phone", { required: requiredMessage }) }}
      />
      <TextField inputProps={{ placeholder: "Ваш ник", ...register("username", { required: requiredMessage }) }} />
      <TextField
        inputProps={{
          placeholder: "Ваша дата рождения",
          ...register("birthDate", {
            required: requiredMessage,
            // TODO Не нужно заставлять пользователя писать в конкретном формате. тут либо дейт пикер добавить, либо добавить модуль react-imask
            pattern: /^\d{4}[\-](0?[1-9]|1[012])[\-](0?[1-9]|[12][0-9]|3[01])$/,
          }),
        }}
      />
      <TextField inputProps={{ placeholder: "Ваш город", ...register("location", { required: requiredMessage }) }} />
      <div>
        <p className="text-sm">Выберите ваш пол</p>
        <div className="flex flex-row justify-between">
          <RadioInput
            label="Женский"
            radioProps={{
              value: RegisterRequestSexEnum.Female,
              checked: selectedGender === RegisterRequestSexEnum.Female,
              ...register("sex", { required: requiredMessage }),
            }}
          />
          <RadioInput
            label="Мужской"
            radioProps={{
              value: RegisterRequestSexEnum.Male,
              checked: selectedGender === RegisterRequestSexEnum.Male,
              ...register("sex", { required: requiredMessage }),
            }}
          />
        </div>
      </div>
      <TextField
        inputProps={{
          placeholder: "Пароль",
          type: "password",
          ...register("password", { required: requiredMessage }),
        }}
      />
      <TextField
        inputProps={{
          placeholder: "Повторите пароль",
          type: "password",
          ...register("passwordRepeat", {
            required: requiredMessage,
            validate: (value: string) => {
              if (value !== password) {
                return "Пароли не совпадают";
              }
            },
          }),
        }}
      />
      {Object.values(errors).length > 0 && <p className="text-elements text-xs">{Object.values(errors)[0].message}</p>}
      <Button type="submit" theme="primary" className="self-center">
        Завершить
      </Button>
    </form>
  );
};
