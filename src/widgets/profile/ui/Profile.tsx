import { useProfileInfoStore } from "@entities/profile";
import { ProfileCard } from "@entities/profileCard";
import SubscriberCounter from "@entities/SubscriberCounter/SubscriberCounter.tsx";
import { UserDiscussions } from "@widgets/UserDiscussions/UserDiscussions";
import { AnotherUserDTO, UserDTO, UserDTOSexEnum } from "@shared/api/generatedApi";
import TagGroup from "@shared/ui/components/TagGroup/TagGroup";
import { observer } from "mobx-react-lite";
import { useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import { AboutMe } from "@entities/aboutMe";

export const Profile = observer(() => {
  const { username } = useParams();
  // TODO Брать не из текущего профиля
  const { user, getOtherUser } = useProfileInfoStore();
  const [profile, setProfile] = useState<UserDTO | AnotherUserDTO>({});
  useEffect(() => {
    if (!user || !username) {
      return;
    }
    if (user.username === username) {
      setProfile(user);
    } else {
      getOtherUser(username).then(otherUser => {
        setProfile(otherUser);
      });
    }
  }, [user, username]);

  if (!user) {
    return null;
  }
  const { sex, location, birthDate, followings, followers } = profile;
  const tmpText = "У меня завтра свидание, так что этот опрос может решить мое будущее, помогите ╥﹏╥";
  return (
    <div className="flex flex-col items-center gap-4">
      <ProfileCard
        className="w-full"
        username={username}
        // ! Костыль. У AnotherUserDTO пол это всё ещё string
        sex={sex as UserDTOSexEnum}
        location={location}
        birthDate={birthDate}
        self={user.username === username}
      />
      <AboutMe about={tmpText} />
      <SubscriberCounter
        self={user.username === username}
        followings={followings}
        followers={followers}
        sex={sex as UserDTOSexEnum}
      />
      <TagGroup className="w-full" labelName="Любимые теги" tags={["Лол", "Кек", "Чебурек"]} />
      <UserDiscussions username={username} />
    </div>
  );
});
