import { Component, OnInit, Input, Output, EventEmitter } from '@angular/core';
import { RouterExtensions } from 'nativescript-angular/router';


@Component({
  selector: 'ActBarTitle',
  moduleId: module.id,
  templateUrl: './action-bar-title.component.html',
  styleUrls: ['./action-bar-common.css'],
})
export class ActionBarTitleComponent implements OnInit {
  tapColor: string;
  firstActionTapColor: string;
  @Input() firstActionIcon: string;
  @Input() secondActionIcon: string;
  @Input() showBackButton: boolean;
  @Input('barTitle') barTitle: string;
  @Output() firstActionEvent = new EventEmitter<string>();
  @Output() secondActionEvent = new EventEmitter<string>();

  constructor(private _routerExtensions: RouterExtensions) { }

  ngOnInit() {
    this.tapColor = '#F5F5F5';
    this.firstActionTapColor = '#F5F5F5';
  }

  excecuteFirstAction() {
    this.firstActionTapColor = '#808080';
    this.firstActionEvent.emit();
    setTimeout(() => {
      this.firstActionTapColor = '#F5F5F5';
    }, 100);
  }

  excecuteSecondAction() {
    this.secondActionEvent.emit();
  }

  goBack() {
    this.tapColor = '#808080';
    this._routerExtensions.back();
    setTimeout(() => {
      this.tapColor = '#F5F5F5';
    }, 100);
  }
}
