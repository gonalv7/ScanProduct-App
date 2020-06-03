import { Component, OnInit, Output, EventEmitter, Input } from '@angular/core';
import { CameraUtils } from '~/app/utils/camera-utils';


@Component({
  selector: 'DevicePicture',
  moduleId: module.id,
  templateUrl: './device-picture.component.html',
  styleUrls: ['./device-picture-common.css'],
})
export class DevicePictureComponent implements OnInit {
  @Input() label: string;
  @Output() getPictureEvent = new EventEmitter();
  file: any;
  image: any = "~/assets/default-no-image.png";

  constructor() {}

  ngOnInit() {

  }

  getPicture() {
    CameraUtils.selectCameraOrGalleryOption().then((ret) => {
      this.image = ret['image'];
      this.file = ret['file'];
      this.getPictureEvent.emit(this.file);
    });
  }
}
