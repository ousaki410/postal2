// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLMadCowPawn'
class PLMadCowPawn extends PLCowPawn
	config(User)
	hidecategories(Shadow);

var float PickTargetFreq;

defaultproperties
{
	PickTargetFreq=0.5000000
	PickDudeFreq=1.0000000
	bDiesAfterMilked=true
	CalmDownFreq=0.2000000
	TakesSledgeDamage=0.1500000
	ExplodeHeadSound=Sound'WeaponSounds.flesh_explode'
	bZombie=true
	HeadClass=Class'AWPawns.AWHeadMadCow'
	Gang="EbolaCow"
	ControllerClass=Class'PLPawns.PLMadCowController'
	Skins=/* Array type was not detected. */
}
