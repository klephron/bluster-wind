import { FollowButton } from "@features/follow/ui/Follow";
import { UserDTO, UserDTOSexEnum } from "@shared/api/generatedApi";
import Avatar from "@shared/ui/components/Avatar/Avatar";
import classNames from "classnames";
import { intervalToDuration, parseISO } from "date-fns";

interface ProfileCardProps {
  username: UserDTO["username"];
  sex: UserDTO["sex"];
  location: UserDTO["location"];
  birthDate: UserDTO["birthDate"];
  self: boolean;
  className?: string;
}

export const ProfileCard = ({ username, sex, location, birthDate, self, className }: ProfileCardProps) => {
  const borderClasses = "h-[101px] border border-stroke rounded-md rounded-s-[50.5px] m-1";
  const layoutClasses = "flex justify-between relative";

  const getAge = () => {
    if (!birthDate) {
      return "Не указано";
    }
    const today = new Date();
    let durationInterval;
    // ! Временный костыль. На сервере похоже баг со старыми пользователями. У старого birthDate это число, у нового это ISO дата
    if (typeof birthDate === "number") {
      durationInterval = intervalToDuration({ start: (birthDate as unknown as number) * 1000, end: today });
    } else {
      durationInterval = intervalToDuration({ start: parseISO(birthDate), end: today });
    }
    return `${durationInterval.years} лет`;
  };

  return (
    <div className={classNames(borderClasses, layoutClasses, className)}>
      <div className="flex flex-row gap-3">
        <Avatar size="large" className="m-[-1px]" />
        <div className="flex flex-col py-2">
          <p className="text-lg">{username}</p>
          <p className="text-xs text-textPrimary">{sex === UserDTOSexEnum.Male ? "Парень" : "Девушка"}</p>
          <p className="text-xs text-textPrimary">{location}</p>
          <p className="text-xs text-textPrimary">{getAge()}</p>
        </div>
      </div>
      {!self && (
        <div className="p-2">
          <FollowButton />
        </div>
      )}
    </div>
  );
};
