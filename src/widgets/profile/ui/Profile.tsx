import { useProfileInfoStore } from "@entities/profile";
import { ProfileCard } from "@entities/profileCard";

export const Profile = () => {
  const { user } = useProfileInfoStore();
  const { username, sex, location, birthDate } = user;

  return (
    <div className="w-full flex flex-col items-center">
      <ProfileCard username={username} sex={sex} location={location} birthDate={birthDate} self={false} />
    </div>
  );
};
