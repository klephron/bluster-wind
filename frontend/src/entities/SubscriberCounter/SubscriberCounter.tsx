import { Support, SupportsMale, SupportsFemale } from "@shared/ui/icons/index.ts";
import { ReactElement } from "react";
import { UserDTO, UserDTOSexEnum } from "@shared/api/generatedApi";

interface SubscriberCounterProps extends UserDTO {
  self: boolean;
}

const SubscriberCounter = ({ self, followings, followers, sex }: SubscriberCounterProps) => {
  const followingsIcons: Record<UserDTOSexEnum, ReactElement> = {
    [UserDTOSexEnum.Male]: <SupportsMale />,
    [UserDTOSexEnum.Female]: <SupportsFemale />,
  };

  const vLine = "h-4/5 w-px bg-additional rounded-full self-center justify-self-center";
  const textStyle = "h-full p-0.5 pl-1.5 text-textPrimary";

  return (
    <>
      <div className="w-80 h-12 grid grid-rows-2 text-additional">
        <div className="grid grid-cols-[7fr,1fr,7fr] p-1">
          <div>
            <h6 className="text-xs text-center">{self ? "Вы поддерживаете" : "Поддерживает"}</h6>
            <div className="text-sm flex">
              {followingsIcons[sex!]}
              <p className={textStyle}>{followings}</p>
            </div>
          </div>
          <div className={vLine}></div>
          <div>
            <h6 className="text-xs text-center">{self ? "Вас поддерживают" : "Поддерживают"}</h6>
            <div className="flex text-sm">
              <Support />
              <p className={textStyle}>{followers}</p>
            </div>
          </div>
        </div>
        <hr className="self-end" />
      </div>
    </>
  );
};

export default SubscriberCounter;
