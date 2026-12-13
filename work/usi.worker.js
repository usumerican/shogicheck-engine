/* global YaneuraOu */
"use strict";

const MAIN_SCRIPT_URL = new URL("./yaneuraou.js", self.location.href).href;
importScripts(MAIN_SCRIPT_URL);

let currentInstance;
let pendingCommands = [];

self.addEventListener("message", ({ data }) => {
  if (typeof data !== "string" || !data.length) return;
  if (currentInstance) {
    currentInstance.postMessage(data);
  } else {
    pendingCommands.push(data);
  }
});

YaneuraOu({ mainScriptUrlOrBlob: MAIN_SCRIPT_URL })
  .then((instance) => {
    instance.addMessageListener((line) => {
      self.postMessage(line);
    });
    for (const command of pendingCommands) {
      instance.postMessage(command);
    }
    pendingCommands = [];
    currentInstance = instance;
  })
  .catch((err) => {
    const message = err instanceof Error ? err.message : String(err);
    console.error("YaneuraOu initialization failed:", err);
    self.postMessage(`info string Error: ${message}`);
  });
