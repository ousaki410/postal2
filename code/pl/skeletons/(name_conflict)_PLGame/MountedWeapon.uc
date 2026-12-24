// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon'
class MountedWeapon extends Actor
	abstract
	notplaceable
	hidecategories(Shadow);

	function ();

defaultproperties
{
		MountTime=0.5000000
		DismountTime=0.5000000
		FleshHitSounds=/* Array type was not detected. */
		ShotMarkerMade=Class'Postal2Game.GunfireMarker'
		BulletHitMarkerMade=Class'Postal2Game.BulletHitMarker'
		PawnHitMarkerMade=Class'Postal2Game.PawnShotMarker'
		bEdShouldSnap=true
	}
