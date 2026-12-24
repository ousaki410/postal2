// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.SurvivalistMinigunner'
class SurvivalistMinigunner extends PLMountedWeaponPawn
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	MountedWeaponRotationRate=(Pitch=0,Yaw=4000,Roll=0)
	StumpClass=Class'PLPawns.StumpSurvivalist'
	LimbClass=Class'PLPawns.LimbSurvivalist'
	ADJUST_RELATIVE_HEAD_X=-8.0000000
	bRandomizeHeadScale=false
	ChameleonSkins=/* Array type was not detected. */
	ChameleonMeshPkgs=/* Array type was not detected. */
	ChamelHeadSkins=/* Array type was not detected. */
	ChamelHeadMeshPkgs=/* Array type was not detected. */
	StumpAdjust=(X=5.0000000,Y=0.0000000,Z=0.0000000)
	BlockMeleeFreq=0.9000000
	bNoChamelBoltons=true
	RandomizedBoltons=/* Array type was not detected. */
	Psychic=0.4000000
	Champ=0.7000000
	Cajones=0.7000000
	Temper=0.3500000
	Glaucoma=0.4500000
	Rat=1.0000000
	Compassion=0.0000000
	WarnPeople=0.0000000
	Conscience=0.0000000
	Beg=0.0000000
	PainThreshold=1.0000000
	Reactivity=0.7500000
	Rebel=1.0000000
	WillDodge=0.4000000
	WillKneel=0.2000000
	WillUseCover=0.8000000
	Stomach=1.0000000
	Armor=100.0000000
	ArmorMax=100.0000000
	TalkWhileFighting=0.1000000
	TakesShotgunHeadShot=0.2500000
	TakesRifleHeadShot=0.3000000
	TakesShovelHeadShot=0.3500000
	TakesOnFireDamage=0.4000000
	TakesAnthraxDamage=0.5000000
	TakesShockerDamage=0.1000000
	TalkBeforeFighting=0.1000000
	Fitness=0.9000000
	DialogClass=Class'PLPawns.DialogSurvivalist'
	BaseEquipment=/* Array type was not detected. */
	ViolenceRankTolerance=0
	HealthMax=225.0000000
	Gang="Survivalists"
	PawnInitialState=12
	AttackRange=(Min=512.0000000,Max=4096.0000000)
	ControllerClass=none
	ActorID="Survivalist"
	Mesh=SkeletalMesh'PLCharacters.Avg_Survivalist'
	Skins=/* Array type was not detected. */
	AmbientGlow=30
}
