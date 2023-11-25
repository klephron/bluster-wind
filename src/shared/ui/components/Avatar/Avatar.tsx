import classNames from "classnames";
import { ImgHTMLAttributes } from "react";
import fallbackImage from "@/shared/assets/fallbackImage.png";

type AvatarSize = "large" | "medium" | "small";

interface AvatarProps extends ImgHTMLAttributes<HTMLImageElement> {
  size?: AvatarSize;
}

const avatarSizes: Record<AvatarSize, string> = {
  large: "w-24 h-24",
  medium: "w-7 h-7",
  small: "w-5 h-5",
};

const Avatar = ({ size = "medium", src, onClick, ...props }: AvatarProps) => {
  return (
    <img
      className={classNames("rounded-full bg-additional", avatarSizes[size], onClick && "cursor-pointer")}
      src={src || fallbackImage}
      onClick={onClick}
      {...props}
    />
  );
};

export default Avatar;
