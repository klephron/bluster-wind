import { FAB } from "@shared/ui/components/FAB/FAB";
import { Add, Check } from "@shared/ui/icons";
import { useState } from "react";

export const FollowButton = () => {
  const [isAdded, setIsAddded] = useState(false);
  return (
    <FAB theme={isAdded ? "secondary" : "primary"} onClick={() => setIsAddded(!isAdded)}>
      {isAdded ? <Check /> : <Add />}
    </FAB>
  );
};
