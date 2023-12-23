import classNames from "classnames";
import { HTMLAttributes, ReactNode } from "react";

interface CardProps extends HTMLAttributes<HTMLDivElement> {
  children?: ReactNode;
}

export const Card = ({ children, className, onClick }: CardProps) => {
  const baseClassName = "max-w-[335px] overflow-y-hidden px-4 pt-[11px] pb-[18px] border border-round rounded-[5px]";
  const hoverClassName = "hover:cursor-pointer";
  return (
    <div onClick={onClick} className={classNames(baseClassName, hoverClassName, className)}>
      {children}
    </div>
  );
};
