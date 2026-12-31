// EspProvider.h - read-only game memory provider for the ESP overlay (runs inside the jinsb app process).
//
// It reads the Game process (App Store 荒野行動, process name "Game") through jinsb's persistent KRW memory
// engine (MemoryEngine.h, carrier=socket) with jinsb_engine_read_fast() and never writes. The provider is
// intentionally split from the renderer (tweak_sources/ESP/ESP.m):
//   * confirmed camera chain: base(/Game)+0x6E6C968 -> +0x40 -> +0x58 -> +0x248 = ICamera;
//     matrix float[12] +0x434, fov +0x46C, w/h +0x420/+0x422, origin xyz +0x7C.
//   * confirmed Python heap: _PyRuntime base+0x6CDB9C0 ("xdebugpy", version 0x030E00F0) -> interpreters.head
//     (+0x28 debug offset) -> builtins (+0x1DE8) dict -> builtins['genv'] (ClientEnv) -> player / combat_player /
//     space -> space.avatars dict. CPython 3.14 object layout (managed dict / inline values / legacy dict /
//     split combined dicts) is read directly.
//   * enemy/HP/name/team/bones fields are not final yet; the provider already classifies avatars from the
//     confirmed attributes (id, is_in_team, ori_name, model, type name) and looks for common candidate
//     attributes (position/pos, health/hp/max_health/max_hp, name/player_name/nickname, team/team_id/faction,
//     is_robot/IsRobot/robot, is_bot/IsBot, IsAvatar/IsPlayer). New confirmed chains can be added in
//     esp_entity_dynamic_update()/esp_entity_static_update() without touching the renderer.
//   * a synthetic "demo" mode feeds dummy entities (team/enemy/bot, boxes, bones, HP) to test the canvas
//     renderer and orientation without game memory.
//
// All functions must be called on the tweak queue (single serial consumer) or under the caller's own lock.
#ifndef JINSB_ESP_PROVIDER_H
#define JINSB_ESP_PROVIDER_H

#include <stdint.h>
#include <stddef.h>
#include <sys/types.h>

#ifdef __cplusplus
extern "C" {
#endif

#define ESP_MAX_ENTITIES 64
#define ESP_BONE_COUNT 15

// Fixed bone topology shared with the canvas renderer (ESP.m).
enum {
    ESP_BONE_HEAD = 0, ESP_BONE_NECK = 1, ESP_BONE_PELVIS = 2,
    ESP_BONE_LSHOULDER = 3, ESP_BONE_LELBOW = 4, ESP_BONE_LHAND = 5,
    ESP_BONE_RSHOULDER = 6, ESP_BONE_RELBOW = 7, ESP_BONE_RHAND = 8,
    ESP_BONE_LHIP = 9, ESP_BONE_LKNEE = 10, ESP_BONE_LFOOT = 11,
    ESP_BONE_RHIP = 12, ESP_BONE_RKNEE = 13, ESP_BONE_RFOOT = 14
};

enum { ESP_KIND_SELF = 0, ESP_KIND_TEAM = 1, ESP_KIND_ENEMY = 2, ESP_KIND_BOT = 3 };

// attrMask bits (debug: which candidate attributes resolved for this entity)
enum {
    ESP_ATTR_POSITION  = 1u << 0,
    ESP_ATTR_HEALTH    = 1u << 1,
    ESP_ATTR_MAXHEALTH = 1u << 2,
    ESP_ATTR_NAME      = 1u << 3,
    ESP_ATTR_TEAM      = 1u << 4,
    ESP_ATTR_FACTION   = 1u << 5,
    ESP_ATTR_IN_TEAM   = 1u << 6,
    ESP_ATTR_ORI_NAME  = 1u << 7,
    ESP_ATTR_MODEL     = 1u << 8,
    ESP_ATTR_ROBOT     = 1u << 9,
    ESP_ATTR_AVATAR    = 1u << 10,
    ESP_ATTR_PLAYER    = 1u << 11
};

// Tentative world-unit calibration (world positions look like centimetres: camera-player ~117 units,
// camera speed ~1000 units/s). Distance text is OFF by default; adjust here once RE confirms.
#define ESP_DISTANCE_SCALE 0.01f          // world units -> metres
#define ESP_ENTITY_HEIGHT_UNITS 180.0f    // assumed human height for the projected box
#define ESP_ENTITY_WIDTH_UNITS 52.0f

typedef struct { float x, y, z; } EspVec3;
typedef struct { float x, y; } EspVec2;

typedef struct {
    int index;
    char id[40];                 // dict key / avatar id
    char name[48];               // display name (attribute, else ori_name, else id)
    char typeName[32];           // Python type name (PlayerCombatAvatar / CombatAvatar / ...)
    char className[40];          // short class name (same as typeName for Python heap objects)
    int kind;                    // ESP_KIND_TEAM / ENEMY / BOT (self entities are not rendered)
    int isSelf, isTeammate, isEnemy, isBot;
    int inTeamKnown, isInTeam;
    int hasTeam;
    int team;
    int hasPosition;
    EspVec3 world;               // world position (raw game units)
    float distance;              // world units from camera origin
    float distanceMeters;        // distance * ESP_DISTANCE_SCALE
    int inFront, onScreen;
    int hasBox;
    float left, top, right, bottom;   // normalized camera-viewport coordinates (0..1, y down)
    int hasHp;
    float hp;                    // 0..1
    int alive;
    int hasBones;
    unsigned int boneMask;
    EspVec2 bones[ESP_BONE_COUNT];    // normalized camera-viewport coordinates
    int hasOriName;
    char oriName[32];
    uint64_t avatarPtr, modelPtr, skeletonPtr, entityPtr;
    unsigned int attrMask;
    int resolved;                // 1 when the avatar's attribute dict was scanned
} EspEntity;

typedef struct {
    int engineReady;
    int targetFound;
    int pid;
    char targetName[32];
    uint64_t base;
    int baseOK;
    uint64_t enginePtr, gameplayPtr, clientPlayerPtr, cameraPtr;
    int camOK;
    int camValid;
    EspVec3 camOrigin;
    float camFov, camNear, camFar;
    int camW, camH;
    float camMatrix[12];
    int camFlag430;
    int genvOK;
    uint64_t runtimePtr, interpPtr, builtinsPtr, genvPtr;
    uint64_t playerObj, combatPlayerObj, spaceObj, avatarsDict;
    int posOK;
    EspVec3 localPos;
    int spaceOK, avatarsOK;
    int avatarsUsed, avatarsEntries, avatarsKind;
    int selfCount, teamCount, enemyCount, botCount;
    int detected;                // non-self avatars classified (team + enemy + bot)
    int visible;                 // in front and on screen (with margin)
    int inFrontCount, onScreenCount;
    int pendingResolve;          // avatars still waiting for their first attribute scan (budgeted)
    int stage;                   // ESP_STAGE_*
    char lastError[192];
    char progress[256];
    uint64_t reads, readFailures;
    double updateMs;
    int demo;
    double lastUpdateTime;
} EspProviderStatus;

enum {
    ESP_STAGE_NONE = 0, ESP_STAGE_ENGINE = 1, ESP_STAGE_TARGET = 2, ESP_STAGE_BASE = 3,
    ESP_STAGE_CAMERA = 4, ESP_STAGE_PYTHON = 5, ESP_STAGE_SPACE = 6, ESP_STAGE_AVATARS = 7,
    ESP_STAGE_DONE = 8, ESP_STAGE_DEMO = 9
};

void esp_provider_reset(void);
void esp_provider_set_demo(int demo);
int esp_provider_demo(void);
void esp_provider_set_force_resolve(void);
int esp_provider_update(void);
int esp_provider_entity_count(void);
const EspEntity *esp_provider_entities(void);
const EspProviderStatus *esp_provider_status(void);
// Copy of the entity array with the given max count; returns the number copied.
int esp_provider_copy_entities(EspEntity *out, int maxCount);
// Human readable attrMask flags, e.g. "position|in_team|model" (debug).
void esp_provider_attr_names(unsigned int mask, char *out, size_t outSize);

#ifdef __cplusplus
}
#endif
#endif
