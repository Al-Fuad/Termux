#include "include/termux/termux_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "termux_plugin.h"

void TermuxPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  termux::TermuxPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
