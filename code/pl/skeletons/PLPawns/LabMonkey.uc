// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.LabMonkey'
class LabMonkey extends AnimalPawn
	config(User)
	hidecategories(Shadow);

function ();

defaultproperties
{
	bMonkeyLockedUp=true
	bMonkeyAlreadyHasPistol=true
	WalkSpeed=200.0000000
	RunSpeed=450.0000000
	WalkAnimRate=2.0000000
	RunAnimRate=2.0000000
	RunNoWeaponAnimRate=3.0000000
	DeathAnimRate=1.5000000
	PistolDamage=18.0000000
	PistolMomentum=30000.0000000
	PistolTraceDist=10000.0000000
	PistolAccuracy=0.7000000
	PistolFireOffset=(X=30.0000000,Y=0.0000000,Z=6.0000000)
	PistolFireSound=Sound'WeaponSounds.pistol_fire'
	PistolDamageType=Class'BaseFX.BulletDamage'
	PistolMuzzleFlashClass=Class'PLFX.LabMonkeyPistolMuzzleFlashEmitter'
	FleshHitSounds=/* Array type was not detected. */
	ShotMarkerMade=Class'Postal2Game.GunfireMarker'
	BulletHitMarkerMade=Class'Postal2Game.BulletHitMarker'
	PawnHitMarkerMade=Class'Postal2Game.PawnShotMarker'
	PistolDropVelocity=256.0000000
	PistolPickupClass=Class'Inventory.PistolPickup'
	PistolBone="Bip01 R Hand"
	PistolStaticMesh=StaticMesh'TP_Weapons.Pistol3'
	PistolEquipSound=Sound'WeaponSounds.weapon_select'
	HealthMax=100.0000000
	GroundSpeed=450.0000000
	ControllerClass=Class'PLPawns.LabMonkeyController'
	ActorID="LabMonkey"
	Mesh=SkeletalMesh'Animals.meshMonkey'
	AmbientGlow=30
	CollisionRadius=16.0000000
	CollisionHeight=32.0000000
	bBlockActors=false
	bBlockPlayers=false
	bEdShouldSnap=true
}
