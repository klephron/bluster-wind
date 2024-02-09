import { UserDTO } from "@shared/api/generatedApi";
import { api } from "@shared/api/initApi";
import { clearAuthToken, getAuthToken, setAuthToken } from "@shared/lib/sessionStorageUtils";
import { makeAutoObservable } from "mobx";

export class ProfileInfoStore {
  constructor() {
    makeAutoObservable(this);
    if (getAuthToken()) {
      this.fetchUserInfo();
    }
  }
  private _user: UserDTO | null = null;

  fetchUserInfo = async () => {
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
  };

  login = async (credentials: { username: string; password: string }) => {
    // ! Сервер возвращеает не LoginRequest, а token
    const { data } = await api.login(credentials);
    const token = (data as any).token;
    setAuthToken(token);
    return await this.fetchUserInfo();
  };

  logout = () => {
    clearAuthToken();
    this.user = null;
  };

  get user() {
    return this._user;
  }
  set user(user: UserDTO | null) {
    this._user = user;
  }
  getUserName = (): string | undefined => {
    if (this._user) {
      return this._user.username;
    }
    return;
  };

  getOtherUser = async (username: string) => {
    // TODO сделать обработку ошибок
    return (await api.getAnotherProfileByUsername(username)).data;
  };

  followUser = async (followId: number) => {
    return (await api.followUser(followId)).data;
  };

  unfollowUser = async (followId: number) => {
    return (await api.unfollowUser(followId)).data;
  };
}
