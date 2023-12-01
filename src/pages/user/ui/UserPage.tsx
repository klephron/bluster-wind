import { ProfileInfoProvider } from "@entities/profile";
import { Profile } from "@widgets/profile";

export const UserPage = () => {
  return (
    <ProfileInfoProvider>
      <Profile />
    </ProfileInfoProvider>
  );
};
