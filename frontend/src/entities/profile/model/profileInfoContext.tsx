import { ReactNode, createContext } from "react";
import { ProfileInfoStore } from "./profileInfoStore";

export const ProfileInfoContext = createContext<ProfileInfoStore | null>(null);

export const ProfileInfoProvider = ({ children }: { children?: ReactNode }) => {
  const profileInfoStore = new ProfileInfoStore();
  return <ProfileInfoContext.Provider value={profileInfoStore}>{children}</ProfileInfoContext.Provider>;
};
