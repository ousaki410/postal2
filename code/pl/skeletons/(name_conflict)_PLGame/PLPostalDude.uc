// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.PLPostalDude'
class PLPostalDude extends PLDude
	config(Footsteps)
	hidecategories(Shadow);

	function ();

defaultproperties
{
		PreInjuryHeadSkin=Texture'AW_Characters.Special.Dude_AW'
		PostInjuryHeadSkin=Texture'AW_Characters.Special.Dude_AW_Bandage'
		ExpectedHeadMesh=SkeletalMesh'MoreHeads.AW_Dude'
		OldHeadMesh=SkeletalMesh'heads.AvgDude'
		GrenadeSuicideEnhanced=Texture'AW7Tex.Nuke.nuclear_grenade'
		LeftHandBirdClass=Class'PLInventory.PLHandsWeaponLeft'
		HandsClassNormal="PLInventory.PLHandsWeapon"
		Footprints=/* Array type was not detected. */
		DialogClass=Class'PLPawns.DialogDudePL'
		BaseEquipment=/* Array type was not detected. */
		Skins=/* Array type was not detected. */
		AmbientGlow=30
	}
