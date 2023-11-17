import "./styles/App.css";
import { counterStore } from "../entities/counter/model/store";
import { observer } from "mobx-react-lite";

export const App = observer(() => {
  const { counter } = counterStore;

  return (
    <>
      <h1>Vite + React + Tailwind + MobX</h1>
      <div className="card">
        <p>count is {counter}</p>
        <p>
          Edit <code>src/App.tsx</code> and save to test HMR
        </p>
      </div>
      <div className="flex flex-row justify-center gap-2">
        <button onClick={() => counterStore.decrementCounter()}>
          Decrement
        </button>
        <button onClick={() => counterStore.incrementCounter()}>
          Increment
        </button>
      </div>
    </>
  );
});

export default App;
