// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.BanditLeader'
class BanditLeader extends PLMountedWeaponPawn
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	TwoEarsHealthText="**TwoEarsHealth**"
	HealthBarText_Wuss="01 Two-Ears"
	HealthBarText_Easy="15 Two-Ears"
	HealthBarText_Normal="32 Two-Ears"
	HealthBarText_Moderate="52 Two-Ears"
	HealthBarText_Hard="63 Two-Ears"
	HealthBarText_Badass="74 Two-Ears"
	HealthBarText_SuperBadass="82 Two-Ears"
	HealthBarText_Impossible="112 Two-Ears the Almost Invincible"
	MountedWeaponRotationRate=(Pitch=0,Yaw=4000,Roll=0)
	bNoDismemberment=true
	HeadSkin=Texture'ChamelHeadSkins.Male.MWA__006__AvgMale'
	bRandomizeHeadScale=false
	Boltons[0]=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.Bandit.bandit_leather_mask',bAttachToHead=true)
	Boltons[1]=(Bone="NODE_Parent",StaticMesh=StaticMesh'PLCharacterMeshes.Bandit.bandit_mohawk',bAttachToHead=true)
	bCellUser=false
	bNoChamelBoltons=true
	bStartupRandomization=false
	TakesShotgunHeadShot=0.1000000
	TakesRifleHeadShot=0.2000000
	HealthMax=1000.0000000
	Gang="Bandits"
	PawnInitialState=12
	ControllerClass=none
	ActorID="BanditLeader"
	Mesh=SkeletalMesh'PLCharacters.Avg_Bandit'
	Skins=/* Array type was not detected. */
	AmbientGlow=30
	RotationRate=(Pitch=0,Yaw=48000,Roll=0)
}
