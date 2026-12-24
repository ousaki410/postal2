// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.PLHud'
class PLHud extends AchievementHUD
	config(User)
	hidecategories(Shadow);

	function ();

defaultproperties
{
		FlashbangEffect=MotionBlur'(name_conflict)_PLGame.MotionBlur0'
		FlashbangRing=Sound'PL_FlashGrenadeSound.FlashGrenade_Ringing'
		FlashbangFill=Texture'PLHud.Misc.whitebox64'
		FlashbangOverlay=Texture'PLHud.Overlay.flashbang_overlay'
		FastForwardEffect=TexPanner'PLHud.Overlay.FastForwardFuzz_Pan'
		FastForwardIcon=Texture'PLHud.Overlay.FastForwardIcon'
		startinjuries=/* Array type was not detected. */
		walkinjuries=/* Array type was not detected. */
		stopinjuries=/* Array type was not detected. */
	}
