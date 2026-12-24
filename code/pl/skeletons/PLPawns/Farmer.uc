// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.Farmer'
class Farmer extends Bystander
	config(Footsteps)
	hidecategories(Shadow);

defaultproperties
{
	HeadSkin=Texture'PLCharacterSkins.Farmer.Farmer_Head'
	HeadMesh=SkeletalMesh'PLHeads.Head_Grandpa'
	bRandomizeHeadScale=false
	bCellUser=false
	bNoChamelBoltons=true
	bStartupRandomization=false
	DialogClass=Class'BasePeople.DialogMale'
	BaseEquipment=/* Array type was not detected. */
	Gang="Farmer"
	ActorID="Farmer"
	Mesh=SkeletalMesh'Characters.Avg_Grandpa'
	Skins=/* Array type was not detected. */
	AmbientGlow=30
}
