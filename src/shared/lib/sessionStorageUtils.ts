export const getAuthToken = () => {
  return sessionStorage.getItem("authToken");
};
export const setAuthToken = (token: string) => {
  sessionStorage.setItem("authToken", token);
};
