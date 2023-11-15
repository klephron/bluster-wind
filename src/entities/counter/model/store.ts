import { makeAutoObservable } from "mobx";

export class CounterStore {
  constructor() {
    makeAutoObservable(this);
  }

  counter: number = 0;

  incrementCounter() {
    this.counter++;
  }

  decrementCounter() {
    this.counter--;
  }
}

export const counterStore = new CounterStore();
