import { FAB } from "@shared/ui/components/FAB/FAB";
import { Add, Check } from "@shared/ui/icons";
import { useEffect, useState } from "react";
import { useProfileInfoStore } from "@entities/profile";
import { useParams } from "react-router-dom";

export const FollowButton = () => {
  const [isAdded, setIsAdded] = useState(false);
  const { getOtherUser, followUser, unfollowUser } = useProfileInfoStore();
  const [otherUserID, setOtherUserID] = useState(-1);
  const params = useParams();

  useEffect(() => {
    getOtherUser(params.username!).then(user => {
      setIsAdded(user.isFollowed!);
      setOtherUserID(user.id!);
    });
  }, []);
  const handleFollowButton = () => {
    if (isAdded) {
      unfollowUser(otherUserID);
    } else {
      followUser(otherUserID);
    }
    setIsAdded(!isAdded);
  };

  return (
    <FAB theme={isAdded ? "secondary" : "primary"} onClick={handleFollowButton}>
      {isAdded ? <Check /> : <Add />}
    </FAB>
  );
};
