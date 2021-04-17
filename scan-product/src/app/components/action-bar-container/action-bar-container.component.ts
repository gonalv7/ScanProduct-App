import { Component, OnInit, Input, Output, EventEmitter } from '@angular/core';
import { RouterExtensions } from 'nativescript-angular/router';


@Component({
  selector: 'ActBarContainer',
  moduleId: module.id,
  templateUrl: './action-bar-container.component.html',
  styleUrls: ['./action-bar-container-common.css'],
})
export class ActionBarContainerComponent implements OnInit {
  tapColor: string;
  firstActionTapColor: string;
  @Input() firstActionIcon: string;
  @Input() secondActionIcon: string;
  @Input() showBackButton: boolean;
  @Input() showSpinner: boolean = false;
  @Input('barTitle') barTitle: string;
  @Output() firstActionEvent = new EventEmitter<string>();
  @Output() secondActionEvent = new EventEmitter<string>();

  constructor(private _routerExtensions: RouterExtensions) { }

  ngOnInit() {
    this.tapColor = '#00264D';
    this.firstActionTapColor = '#00264D';
  }

  excecuteFirstAction() {
    this.firstActionTapColor = '#808080';
    this.firstActionEvent.emit();
    setTimeout(() => {
      this.firstActionTapColor = '#00264D';
    }, 100);
  }

  excecuteSecondAction() {
    this.secondActionEvent.emit();
  }

  goBack() {
    this.tapColor = '#808080';
    this._routerExtensions.back();
    setTimeout(() => {
      this.tapColor = '#00264D';
    }, 100);
  }
}
