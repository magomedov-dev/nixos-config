# Аудио: PipeWire заменяет PulseAudio и JACK.
#
# pulse.enable — совместимость с PulseAudio-клиентами (через pipewire-pulse),
# jack.enable — JACK API, alsa.* — низкоуровневый доступ ALSA и 32-бит
# приложения (Wine, Steam). rtkit позволяет PipeWire поднимать приоритет
# потоков без root — без него возможны хрипы под нагрузкой.
{ ... }:

{
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
}
