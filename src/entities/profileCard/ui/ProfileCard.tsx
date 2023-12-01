import { FollowButton } from "@features/follow/ui/Follow";
import { UserDTO } from "@shared/api/generatedApi";
import Avatar from "@shared/ui/components/Avatar/Avatar";
import classNames from "classnames";
import { intervalToDuration, parse } from "date-fns";

interface ProfileCardProps {
  username: UserDTO["username"];
  sex: UserDTO["sex"];
  location: UserDTO["location"];
  birthDate: UserDTO["birthDate"];
  self: boolean;
}

export const ProfileCard = ({ username, sex, location, birthDate, self }: ProfileCardProps) => {
  const borderClasses = "w-80 h-[101px] border border-stroke rounded-md rounded-s-[50.5px] m-1";
  const layoutClasses = "flex justify-between relative";

  const getAge = () => {
    if (!birthDate) {
      return "Не указано";
    }
    const today = new Date();
    const birthDateParsed = parse(birthDate, "dd.MM.yyyy", today);
    const durationInterval = intervalToDuration({ start: birthDateParsed, end: today });
    return `${durationInterval.years} лет`;
  };

  return (
    <div className={classNames(borderClasses, layoutClasses)}>
      <div className="flex flex-row gap-3">
        <Avatar size="large" className="m-[-1px]" />
        <div className="flex flex-col py-2">
          <p className="text-lg">{username}</p>
          <p className="text-xs text-textPrimary">{sex}</p>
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
