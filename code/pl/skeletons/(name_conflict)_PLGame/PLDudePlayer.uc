// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer'
class PLDudePlayer extends PLPlayer
	config(User)
	hidecategories(Shadow);

	function ();

defaultproperties
{
		SellHint1="Press %KEY_InventoryActivate% to sell this item."
		SellHint2="Maybe you'll get a good price for it!"
		ThirdPersonCameraOffset=(X=-40.0000000,Y=30.0000000,Z=70.0000000)
		BeginDualWield=Sound'PL-ItemSounds.DualWield.DualWieldStart'
		DualWieldAmbient=Sound'PL-ItemSounds.DualWield.DualWieldLoop'
		EndDualWield=Sound'PL-ItemSounds.DualWield.DualWieldWindDown'
		DudeZombieKill=/* Array type was not detected. */
		CheatClass=Class'(name_conflict)_PLGame.PLCheatManager'
	}
