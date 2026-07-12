import { LightningElement, wire } from 'lwc';
import queryAccountsByRevenue
  from '@salesforce/apex/AccountListControllerLwc.queryAccountsByRevenue';

export default class AccountFinder extends LightningElement {
  annualRevenue = null; // reactive property
  handleChange(event) {
    this.annualRevenue = event.target.value;
  }

  reset(){
    this.annualRevenue = null;}

    @wire(queryAccountsByRevenue, { annualRevenue: '$annualRevenue' })
  accounts; // { data, error }
}