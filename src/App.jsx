import React, { useEffect, useRef } from "react";
import { RiCloseLargeFill } from "@remixicon/react";
import { handleSiteClass } from "./site";

const App = () => {
  const canvasRef = useRef();
  useEffect(() => {
    if (!canvasRef.current) return;
    handleSiteClass(canvasRef.current);
  }, []);
  return (
    <div className="app w-full flex h-screen bg-zinc-900 text-white">
      <div ref={canvasRef} className="canvas w-1/2 h-screen relative">
        <a
          className="flex items-center text-2xl opacity-60 font-base fixed top-10 right-10"
          href=""
        >
          Close menu <RiCloseLargeFill className="ml-1" />
        </a>
        <div className="images w-[25vw] h-[32vw] absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2">
          <img
            className="absolute w-full h-full object-cover"
            src="/assets/first.jpg"
            alt=""
          />
          <img
            className="absolute w-full h-full object-cover"
            src="/assets/second.jpg"
            alt=""
          />
          <img
            className="absolute w-full h-full object-cover"
            src="/assets/third.jpg"
            alt=""
          />
          <img
            className="absolute w-full h-full object-cover"
            src="/assets/fourth.jpg"
            alt=""
          />
        </div>
      </div>
      <div className="w-1/2 h-screen flex items-center justify-center">
        <div className="links flex flex-col gap-10">
          <a
            className="lowercase transition-all hover:ml-5 opacity-30 hover:opacity-100 block tracking-tight text-6xl"
            href=""
          >
            <small className="text-xl tracking-normal mr-1">01.</small>Bello
            spettacolo
          </a>
          <a
            className="lowercase transition-all hover:ml-5 opacity-30 hover:opacity-100 block tracking-tight text-6xl"
            href=""
          >
            <small className="text-xl tracking-normal mr-1">02.</small>Dolce far
            niente
          </a>
          <a
            className="lowercase transition-all hover:ml-5 opacity-30 hover:opacity-100 block tracking-tight text-6xl"
            href=""
          >
            <small className="text-xl tracking-normal mr-1">03.</small>
            Sofisticado
          </a>
          <a
            className="lowercase transition-all hover:ml-5 opacity-30 hover:opacity-100 block tracking-tight text-6xl"
            href=""
          >
            <small className="text-xl tracking-normal mr-1">04.</small>Bello
            Magnifico
          </a>
        </div>
      </div>
    </div>
  );
};

export default App;
