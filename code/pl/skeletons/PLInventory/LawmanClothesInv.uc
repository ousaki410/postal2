// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.LawmanClothesInv'
class LawmanClothesInv extends ClothesInv
	hidecategories(Shadow);

function ();

defaultproperties
{
	HandsTexture=Texture'PLCharacterSkins.Dude.LS_hands_CowboyDisguise'
	FootTexture=Texture'PLCharacterSkins.Dude.Dude_CowboyDisguise'
	BodyMesh=SkeletalMesh'Characters.Avg_M_LS_Pants'
	BodySkin=Texture'PLCharacterSkins.Dude.Dude_CowboyDisguise'
	HeadMesh=SkeletalMesh'MoreHeads.AW_Dude'
	HeadSkin=Texture'AW_Characters.Special.Dude_AW_Bandage'
	HudSplats=/* Array type was not detected. */
	bAllowKeep=false
	bIsCopUniform=true
	Bolton=(Bone="NODE_Parent",StaticMesh=StaticMesh'Boltons_Package.Hats.CowboyHat02_M',bAttachToHead=true)
	BoltonRelativeLocation=(X=0.0000000,Y=-3.0000000,Z=2.0000000)
	bPaidFor=true
	Hint1="Press %KEY_InventoryActivate% to wear"
	Hint2="Lawman disguise."
	PowerupName="Lawman Clothes"
	PowerupDesc="Gee, I wonder what you can do with these?"
	InventoryGroup=103
	GroupOffset=5
	PickupClass=Class'PLInventory.LawmanClothesPickup'
	Icon=Texture'PLHud.Icons.Icon_Inv_CowboyDisguise'
}
