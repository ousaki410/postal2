// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.ObeseBitch'
class ObeseBitch extends PLBossPawn
	config(Footsteps)
	hidecategories(Shadow);

state Living
{
}

defaultproperties
{
	WalkSpeed=112.0000000
	RunSpeed=750.0000000
	CollisionBoltonClass=Class'PLPawns.ObeseBitchCollision'
	CollisionBoltons=/* Array type was not detected. */
	DialogButtStomp=/* Array type was not detected. */
	DialogBellyFlop=/* Array type was not detected. */
	DialogLeap=/* Array type was not detected. */
	DialogDash=/* Array type was not detected. */
	PeacefulTakedownEvent="ObeseBitchTakenDown"
	ViolentTakedownEvent="ObeseBitchTakenDown"
	bNoDismemberment=true
	AW_SPMeshAnim=none
	ExtraAnims=/* Array type was not detected. */
	ADJUST_RELATIVE_HEAD_X=10.0000000
	HeadSkin=Texture'PLCharacterSkins.ObeseBitch.ObeseBitch_Head'
	HeadMesh=SkeletalMesh'heads.FatFem'
	HeadScale=(X=1.5000000,Y=1.5000000,Z=1.5000000)
	CoreMeshAnim=MeshAnimation'PLCharacters.animObeseBitch'
	bCellUser=false
	HealthMax=1250.0000000
	bIsFemale=true
	ControllerClass=Class'PLPawns.ObeseBitchController'
	ActorID="ObeseBitch"
	Mesh=SkeletalMesh'PLCharacters.ObeseBitch'
	Skins=/* Array type was not detected. */
	TransientSoundVolume=255.0000000
	TransientSoundRadius=400.0000000
	CollisionRadius=35.0000000
	CollisionHeight=106.0000000
	bBlockZeroExtentTraces=false
}
