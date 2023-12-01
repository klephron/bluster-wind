import { UserDTO } from "@shared/api/generatedApi";
import { api } from "@shared/api/initApi";
import { makeAutoObservable } from "mobx";

export class ProfileInfoStore {
  constructor() {
    makeAutoObservable(this);
  }
  user: UserDTO = {
    username: "BlusterAdmin",
    email: "admin@bluster.ru",
    phone: "+71234567890",
    birthDate: "26.11.2023",
    sex: "Мужчина",
    location: "Санкт-Петербург",
    followers: 69,
    followings: 322,
    accountType: "",
  };

  async fetchUserInfo() {
    try {
      const { data } = await api.getProfile();
      if (data) {
        this.user = data;
      }
      return true;
    } catch (e) {
      console.log(e);
      return false;
    }
  }

  getUser() {
    return this.user;
  }

  getUserName(): string | undefined {
    return this.user.username;
  }
}
