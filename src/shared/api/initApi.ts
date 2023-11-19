import { Configuration, ConfigurationParameters, DefaultApi } from "./generatedApi";

const configurationParameters: ConfigurationParameters = {
  basePath: "http://90.156.229.249:8097",
};

const configuration = new Configuration(configurationParameters);

export const api = new DefaultApi(configuration);
