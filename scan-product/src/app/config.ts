// const { release } = require('../release-info.json');
const release = false;
export class Config {
  static apiUrl = (release ? 'https://scan-product-dev.herokuapp.com/api' : 'https://scan-product-dev.herokuapp.com/api');
  static appKey = 'kid_HyHoT_REf';
  static authHeader = 'Basic a2lkX0h5SG9UX1JFZjo1MTkxMDJlZWFhMzQ0MzMyODFjN2MyODM3MGQ5OTIzMQ';
  static token = '';

  static FB_GRAPH_API_URL = 'https://graph.facebook.com/v2.9';
  static NO_IMAGE_NAME = 'other/default-no-image.png';

  static CLOUDINARY_URL = (release ? 'https://res.cloudinary.com/nogluten-prod/image/upload/w_500/' : 'https://res.cloudinary.com/nogluten/image/upload/w_500/');
  static CLOUDINARY_THUMB_URL = (release ? 'https://res.cloudinary.com/nogluten-prod/image/upload/t_media_lib_thumb/' : 'https://res.cloudinary.com/nogluten/image/upload/t_media_lib_thumb/');

  static SERVICE_ERR_CODE = 'e';
  static DEFAULT_ERR = 'El servicio no está disponible. Inténtelo más tarde';
  static DEFAULT_TITLE = 'Información';
}