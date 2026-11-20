{
  "browser.uidensity" = 1;
  "extensions.pocket.api" = "";
  "extensions.pocket.enabled" = false;
  "extensions.pocket.site" = "";
  "extensions.pocket.oAuthConsumerKey" = "";
  "full-screen-api.transition-duration.enter" = "0";
  "full-screen-api.transition-duration.leave" = "0";
  "full-screen-api.warning.timeout" = 0;
  "privacy.trackingprotection.enabled" = true;
  "privacy.donottrackheader.enabled" = true;
  "toolkit.telemetry.archive.enabled" = false;
  "toolkit.telemetry.bhrPing.enabled" = false;
  "toolkit.telemetry.cachedClientID" = "";
  "toolkit.telemetry.firstShutdownPing.enabled" = false;
  "toolkit.telemetry.hybridContent.enabled" = false;
  "toolkit.telemetry.newProfilePing.enabled" = false;
  "toolkit.telemetry.previousBuildID" = "";
  "toolkit.telemetry.reportingpolicy.firstRun" = false;
  "toolkit.telemetry.server" = "";
  "toolkit.telemetry.server_owner" = "";
  "toolkit.telemetry.shutdownPingSender.enabled" = false;
  "toolkit.telemetry.unified" = false;
  "toolkit.telemetry.updatePing.enabled" = false;
  "datareporting.healthreport.infoURL" = "";
  "datareporting.healthreport.uploadEnabled" = false;
  "datareporting.policy.dataSubmissionEnabled" = false;
  "datareporting.policy.firstRunURL" = "";
  "browser.tabs.crashReporting.sendReport" = false;
  "browser.tabs.crashReporting.email" = false;
  "browser.tabs.crashReporting.emailMe" = false;
  "breakpad.reportURL" = "";
  "security.ssl.errorReporting.automatic" = false;
  "toolkit.crashreporter.infoURL" = "";
  "network.allow-experiments" = false;
  "dom.ipc.plugins.reportCrashURL" = false;
  "dom.ipc.plugins.flash.subprocess.crashreporter.enabled" = false;
  # "network.trr.mode" = 3;
  # "network.trr.uri" = "https://mozilla.cloudflare-dns.com/dns-query";
  "dom.security.https_only_mode" = true;
  "signon.rememberSignons" = false;
  "signon.generation.enabled" = false;
  "signon.autofillForms" = false;
  "browser.contentblocking.category" = "strict";
  "geo.enabled" = false;
  "intl.locale.requested" = "ru,en-US";

  # Отключение AV1: встроенная графика Vega 7 (ядро Lucienne) аппаратно умеет
  # декодировать только H.264, HEVC и VP9 (VCN 2.2 не имеет аппаратного AV1).
  # При включённом AV1 YouTube отдаёт его по умолчанию, и видео декодируется
  # процессором через dav1d — это греет CPU и быстро сажает батарею.
  # Отключение заставляет плееры отдавать VP9, который аппаратно декодируется
  # видеокартой с околонулевой нагрузкой на процессор.
  "media.av1.enabled" = false;

  # Раскладка браузера: «Несколько панелей» = сайдбар + верхняя панель.
  #
  # В UI это «Внешний вид → Боковая панель и раскладка вкладок → Макет
  # браузера», три варианта. zen-settings.js переключает их ровно этими двумя
  # префами (applySidebarLayout), поэтому здесь повторяем ту же комбинацию:
  #   Only Sidebar      → use-single-toolbar=true,  sidebar-expanded=true
  #   Sidebar and Top   → use-single-toolbar=false, sidebar-expanded=true
  #   Collapsed Sidebar → use-single-toolbar=false, sidebar-expanded=false
  # Дефолт Zen здесь другой (use-single-toolbar=true), так что это осознанное
  # переключение на «Несколько панелей»; фиксируем в конфиге, чтобы выбор не
  # зависел от изменений в самом браузере.
  "zen.view.use-single-toolbar" = false;
  "zen.view.sidebar-expanded" = true;

  # Компактный режим: прячется только боковая панель (сайдбар с вкладками),
  # верхняя панель остаётся на месте.
  #   hide-tabbar  — сайдбар, он же вертикальные вкладки (tab bar);
  #   hide-toolbar — верхняя панель (в настройках это чекбокс
  #                  «Hide the top toolbar as well in compact mode»).
  # Дефолты Zen уже такие; фиксируем явно, чтобы никакой клик в настройках
  # не превратил компактный режим в «спрятать всё».
  "zen.view.compact.hide-tabbar" = true;
  "zen.view.compact.hide-toolbar" = false;
}
