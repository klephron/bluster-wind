import { getAuthToken } from "@shared/lib/sessionStorageUtils";
import { Configuration, ConfigurationParameters, DefaultApi } from "./generatedApi";

const configurationParameters: ConfigurationParameters = {
  basePath: "",
  accessToken: () => getAuthToken() || "",
};

export const configuration = new Configuration(configurationParameters);

export const api = new DefaultApi(configuration);
