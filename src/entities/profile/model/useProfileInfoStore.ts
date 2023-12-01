import { useContext } from "react";
import { ProfileInfoContext } from "./profileInfoContext";

export const useProfileInfoStore = () => {
  const store = useContext(ProfileInfoContext);
  if (!store) {
    throw Error("Profile info store has not been initialized");
  }

  return store;
};
