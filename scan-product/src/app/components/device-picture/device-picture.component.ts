import { Component, OnInit, Output, EventEmitter } from '@angular/core';
import { CameraUtils } from '~/app/utils/camera-utils';


@Component({
  selector: 'DevicePicture',
  moduleId: module.id,
  templateUrl: './device-picture.component.html',
  styleUrls: ['./device-picture-common.css'],
})
export class DevicePictureComponent implements OnInit {
  @Output() getPictureEvent = new EventEmitter();
  icon_background_color: string;
  icon_color: string;
  file: any;
  image: any = "~/assets/default-no-image.png";

  constructor() {}

  ngOnInit() {
    this.icon_background_color = '#FFBB4B';
    this.icon_color = '#3C404E';
  }

  getPicture() {
    CameraUtils.selectCameraOrGalleryOption(() => this.tapCameraEffect()).then((ret) => {
      this.image = ret['image'];
      this.file = ret['file'];
      this.getPictureEvent.emit(this.file);
    });
  }

  private tapCameraEffect() {
    this.icon_background_color = this.icon_background_color === '#FFBB4B' ? '#3C404E' : '#FFBB4B';
    this.icon_color = this.icon_color === '#3C404E' ? 'white' : '#3C404E';
  }
}
