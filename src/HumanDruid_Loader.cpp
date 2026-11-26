#include "ScriptMgr.h"

// Clase base vacía para registrar el módulo en el emulador
class mod_human_druid : public PlayerScript {
public:
    mod_human_druid() : PlayerScript("mod_human_druid") {}
};

// Función de carga requerida por AzerothCore
void Addmod_human_druidScripts() {
    new mod_human_druid();
}
