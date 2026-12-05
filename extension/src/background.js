function redirectIfInPrivateNewTab(tabId, url, isIncognito) {
  if (!isIncognito || !url) return;
  const normalized = url.toLowerCase();
  if (
    normalized === "edge://newtab/" ||
    normalized === "edge://newtab" ||
    normalized === "chrome://newtab/" ||
    normalized === "chrome://newtab"
  ) {
    chrome.tabs.update(tabId, { url: "https://www.google.com" });
  }
}

chrome.tabs.onCreated.addListener((tab) => {
  const url = tab.pendingUrl || tab.url || "";
  redirectIfInPrivateNewTab(tab.id, url, tab.incognito);
});

chrome.tabs.onUpdated.addListener((tabId, changeInfo, tab) => {
  if (changeInfo.url) {
    redirectIfInPrivateNewTab(tabId, changeInfo.url, tab.incognito);
  }
});
