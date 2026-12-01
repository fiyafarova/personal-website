/* Loads translations from i18n/*.json and applies them to elements
   marked with data-i18n / data-i18n-alt / data-i18n-content attributes. */

(function () {
  "use strict";

  var SUPPORTED_LANGS = ["en", "ru", "kk", "es"];
  var DEFAULT_LANG = "en";
  var STORAGE_KEY = "lang";

  var cache = {};

  function getStoredLang() {
    var stored = null;
    try {
      stored = localStorage.getItem(STORAGE_KEY);
    } catch (e) {
      stored = null;
    }
    return SUPPORTED_LANGS.indexOf(stored) !== -1 ? stored : DEFAULT_LANG;
  }

  function storeLang(lang) {
    try {
      localStorage.setItem(STORAGE_KEY, lang);
    } catch (e) {
      /* localStorage unavailable (private mode, disabled storage) — ignore */
    }
  }

  function loadDictionary(lang) {
    if (cache[lang]) {
      return Promise.resolve(cache[lang]);
    }
    return fetch("i18n/" + lang + ".json")
      .then(function (res) {
        if (!res.ok) {
          throw new Error("Failed to load i18n/" + lang + ".json");
        }
        return res.json();
      })
      .then(function (data) {
        cache[lang] = data;
        return data;
      });
  }

  function getValue(dict, key) {
    var parts = key.split(".");
    var node = dict;
    for (var i = 0; i < parts.length; i++) {
      if (node == null || typeof node !== "object") {
        return undefined;
      }
      node = node[parts[i]];
    }
    return typeof node === "string" ? node : undefined;
  }

  function translate(key, dict, fallbackDict) {
    var value = getValue(dict, key);
    if (value === undefined) {
      value = getValue(fallbackDict, key);
    }
    return value;
  }

  function applyTranslations(dict, fallbackDict) {
    document.querySelectorAll("[data-i18n]").forEach(function (el) {
      var key = el.getAttribute("data-i18n");
      var value = translate(key, dict, fallbackDict);
      if (value !== undefined) {
        el.textContent = value;
      }
    });

    document.querySelectorAll("[data-i18n-alt]").forEach(function (el) {
      var key = el.getAttribute("data-i18n-alt");
      var value = translate(key, dict, fallbackDict);
      if (value !== undefined) {
        el.setAttribute("alt", value);
      }
    });

    document.querySelectorAll("[data-i18n-content]").forEach(function (el) {
      var key = el.getAttribute("data-i18n-content");
      var value = translate(key, dict, fallbackDict);
      if (value !== undefined) {
        el.setAttribute("content", value);
      }
    });

    document.querySelectorAll("[data-i18n-aria-label]").forEach(function (el) {
      var key = el.getAttribute("data-i18n-aria-label");
      var value = translate(key, dict, fallbackDict);
      if (value !== undefined) {
        el.setAttribute("aria-label", value);
      }
    });
  }

  function setLanguage(lang) {
    if (SUPPORTED_LANGS.indexOf(lang) === -1) {
      lang = DEFAULT_LANG;
    }

    return loadDictionary(DEFAULT_LANG)
      .then(function (fallbackDict) {
        return loadDictionary(lang)
          .then(function (dict) {
            return { dict: dict, effectiveLang: lang };
          })
          .catch(function () {
            // The requested language file failed to load (missing file,
            // server hiccup). Fall back to English rather than showing
            // empty text or raw i18n keys, and be honest about it: the
            // <html lang> and the language selector must reflect what is
            // actually being shown, not what was requested.
            return { dict: fallbackDict, effectiveLang: DEFAULT_LANG };
          })
          .then(function (result) {
            document.documentElement.lang = result.effectiveLang;
            applyTranslations(result.dict, fallbackDict);
            storeLang(lang);

            var select = document.getElementById("langSelect");
            if (select) {
              select.value = result.effectiveLang;
            }
          });
      })
      .catch(function () {
        // Even the English fallback dictionary failed to load. There is
        // nothing left to translate with, so leave the page's built-in
        // English fallback text (already in the HTML) as-is, and make
        // sure <html lang> matches what is actually on screen.
        document.documentElement.lang = DEFAULT_LANG;
      });
  }

  function initLangSelector() {
    var select = document.getElementById("langSelect");
    if (!select) {
      return;
    }
    select.addEventListener("change", function () {
      setLanguage(select.value);
    });
  }

  document.addEventListener("DOMContentLoaded", function () {
    initLangSelector();
    setLanguage(getStoredLang());
  });

  window.i18n = { setLanguage: setLanguage };
})();
