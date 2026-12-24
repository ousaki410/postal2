// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PartnerPawn_Pisstrap'
class PartnerPawn_Pisstrap extends PartnerPawn
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	DeActivateSound=Sound'PissTrap-Movement.PissTrap-DeActivate'
	Idle1Sound=Sound'PissTrap-Movement.PissTrap-Idle1'
	Idle2Sound=Sound'PissTrap-Movement.PissTrap-Idle2'
	Melee1Sound=Sound'PissTrap-Movement.PissTrap-Melee1'
	Melee2Sound=Sound'PissTrap-Movement.PissTrap-Melee2'
	RangedSound=Sound'PissTrap-Movement.PissTrap-Ranged'
	RunSound=Sound'PissTrap-Movement.PissTrap-Run'
	WalkSound=Sound'PissTrap-Movement.PissTrap-Strafe'
	EyesNormal=Shader'PL_Craptrap.craptrap.NeutralScreen'
	eyeslove=Shader'PL_Craptrap.craptrap.HeartScreen'
	EyesAngry=Shader'PL_Craptrap.craptrap.AngryScreen'
	ExtraAnims=/* Array type was not detected. */
	GibsClass=none
	bRandomizeHeadScale=false
	bIsTrained=true
	CoreMeshAnim=MeshAnimation'PLCharacters.pl_pisstrap'
	RandomizedBoltons=/* Array type was not detected. */
	bHasHead=false
	bHeadCanComeOff=false
	BurnSkin=Shader'PL_Craptrap.craptrap.craptrap_shader'
	DialogClass=Class'PLPawns.DialogPisstrap'
	FootKickHead=Sound'MiscSounds.Props.metalhitsground1'
	FootKickBody=Sound'MiscSounds.Props.metalhitsground2'
	ShovelHitHead=Sound'WeaponSounds.shovel_hitwall'
	ShovelCleaveHead=none
	ShovelHitBody=Sound'WeaponSounds.shovel_hitwall'
	bIsAutomaton=true
	bPersistent=true
	bKeepForMovie=true
	bCanCrouch=false
	ActorID="VendACurePawn"
	Mesh=SkeletalMesh'PLCharacters.craptrap'
	Skins=/* Array type was not detected. */
	SoundRadius=512.0000000
	SoundVolume=192
	CollisionHeight=63.0000000
}
