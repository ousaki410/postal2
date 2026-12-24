// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.VendACurePawn'
class VendACurePawn extends PersonPawn
	config(Footsteps)
	hidecategories(Shadow,Boltons,Cell,Character,Police);

state Deactivating extends Shutdown
{
}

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
	DestructionEmitter=Class'PLFX.PisstrapExplosion'
	VendACurePickupBone="Item_nub"
	VendACurePickups=/* Array type was not detected. */
	EventPissedIn="PisstrapsPissedOn"
	GibsClass=none
	bIsTrained=true
	CoreMeshAnim=MeshAnimation'PLCharacters.pl_pisstrap'
	BlockMeleeFreq=0.0000000
	bNoChamelBoltons=true
	Champ=0.7500000
	Cajones=1.0000000
	Temper=0.7000000
	Glaucoma=0.2000000
	Compassion=0.0000000
	WarnPeople=0.0000000
	Conscience=0.0000000
	Beg=0.0000000
	PainThreshold=1.0000000
	Reactivity=0.7000000
	Rebel=1.0000000
	WillDodge=0.4000000
	WillKneel=0.0000000
	WillUseCover=0.1000000
	Stomach=1.0000000
	Greed=0.0000000
	TalkWhileFighting=0.8000000
	bScaredOfPantsDown=false
	TakesShotgunHeadShot=0.5000000
	TakesRifleHeadShot=0.5000000
	TakesShovelHeadShot=0.5000000
	TakesOnFireDamage=0.0000000
	TakesAnthraxDamage=0.0000000
	TakesShockerDamage=0.0000000
	TakesPistolHeadShot=0.5000000
	TakesMachinegunDamage=0.5000000
	TalkBeforeFighting=0.7500000
	Fitness=1.0000000
	bHasHead=false
	bHeadCanComeOff=false
	BurnSkin=Shader'PL_Craptrap.craptrap.craptrap_shader'
	FootKickHead=Sound'MiscSounds.Props.metalhitsground1'
	FootKickBody=Sound'MiscSounds.Props.metalhitsground2'
	ShovelHitHead=Sound'WeaponSounds.shovel_hitwall'
	ShovelCleaveHead=none
	ShovelHitBody=Sound'WeaponSounds.shovel_hitwall'
	TakesChemDamage=0.0000000
	bIsAutomaton=true
	Gang="Vendacure"
	bRiotMode=true
	bCanCrouch=false
	ControllerClass=Class'PLPawns.VendACureController'
	ActorID="VendACurePawn"
	Mesh=SkeletalMesh'PLCharacters.craptrap'
	Skins=/* Array type was not detected. */
	AmbientGlow=30
	SoundRadius=128.0000000
	SoundVolume=192
	CollisionHeight=63.0000000
}
