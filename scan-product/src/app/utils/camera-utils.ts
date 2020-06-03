import * as Camera from 'nativescript-camera';
import * as dialogs from 'tns-core-modules/ui/dialogs';
import { PermissionUtils } from './permission-utils';
import { hasCameraPermissions } from 'nativescript-advanced-permissions/camera';
import { hasFilePermissions } from 'nativescript-advanced-permissions/files';
import { ImageSource, fromAsset } from 'tns-core-modules/image-source/image-source';
import * as imagepicker from 'nativescript-imagepicker';
import { ImageAsset } from 'tns-core-modules/image-asset/image-asset';

export class CameraUtils {
    static selectCameraOrGalleryOption() {
        let image : ImageAsset;
        let file: string;
        return new Promise((resolve, reject) => {
            dialogs.action({
                message: 'Elija una opción',
                cancelButtonText: 'Cancelar',
                actions: ['Sacar foto', 'Escoger de galeria']
            }).then(result => {
                if (result === 'Sacar foto') {
                    if (!hasCameraPermissions()) {
                        PermissionUtils.setCameraPermission('Debe activar el permiso de uso de la cámara', () => Camera.requestPermissions());
                    } else {
                        Camera.takePicture({ width: 640, height: 360, keepAspectRatio: true, saveToGallery: false }).then(picture => {
                            let imageSource: ImageSource;
                            image = picture;
                            fromAsset(picture).then(res => {
                                imageSource = res;
                                const base64 = imageSource.toBase64String('jpg', 30);
                                file = 'data:image/jpg;base64,' + base64;
                                resolve({"image": image, "file": file});
                            });
                        }, (error) => {
                            console.log(error);
                        });
                    }
                } else if (result === 'Escoger de galeria') {
                    if (!hasFilePermissions()) {
                        PermissionUtils.setCameraPermission('Debe activar el permiso de uso de la galeria', () => Camera.requestPermissions());
                    } else {
                        const context = imagepicker.create({
                            mode: 'single'
                        });
                        context.authorize()
                        .then((err) => {
                            return context.present();
                        })
                        .then((selection) => {
                            if (selection[0] !== undefined) {
                                let imageSource: ImageSource;
                                image = selection[0];
                                fromAsset(selection[0]).then(res => {
                                    imageSource = res;
                                    const base64 = imageSource.toBase64String('jpeg', 0);
                                    file = 'data:image/jpeg;base64,' + base64;
                                    resolve({"image": image, "file": file});
                                });
                            }
                        }).catch((error) => {
                            console.log(error);
                        });
                    }
                } else {
                }
            });
        });
    }
}