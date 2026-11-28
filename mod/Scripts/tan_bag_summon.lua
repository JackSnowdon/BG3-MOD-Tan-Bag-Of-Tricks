IF
OnThrown(_Obj, _Template, (CHARACTER)_Thrower, _ActionID, _X, _Y, _Z)
AND
_Template == Stonedlords_Tan_Bag_Of_Tricks_29d3c434-2620-4eab-9f83-ef4e0fc16a76
AND
DB_SDL_TanBag_Uses(_Count)
AND
_Count < 3
AND
IntegerSum(_Count, 1, _NewCount)
AND
Random(8, _Roll)
AND
IntegerSum(_Roll, 1, _RollPlus1)
AND
DB_SDL_TanBag_Animals(_RollPlus1, _AnimalTemplate)
AND
CreateAt(_AnimalTemplate, _X, _Y, _Z, 0, 1, "", (CHARACTER)_New)
THEN
AddPartyFollower(_New, _Thrower);
ApplyStatus(_New, "BLESS", 60.0, 1, _Thrower);
ToInventory((ITEM)_Obj, _Thrower);
NOT DB_SDL_TanBag_Uses(_Count);
DB_SDL_TanBag_Uses(_NewCount);

IF
StatusRemoved(_Summon, "BLESS", _, _)
AND
GetHostCharacter(_Player)
THEN
RemoveAllPartyFollowers(_Player);
DisappearOutOfSightTo((CHARACTER)_Summon, _Player, "Walk", 0, "", 0);
ObjectTimerLaunch(_Summon, "SDL_TanBag_Disappear", 1000);

IF
ObjectTimerFinished(_Summon, "SDL_TanBag_Disappear")
THEN
PlayEffect(_Summon, VFX_Cinematic_VampireSpawn_Despawn_01_548f6966-1fd0-16e7-e977-7f895c7a7752, "", 1.0);
ObjectTimerLaunch(_Summon, "SDL_TanBag_FadeOut", 345);

IF
ObjectTimerFinished(_Summon, "SDL_TanBag_FadeOut")
THEN
SetOnStage(_Summon, 0);