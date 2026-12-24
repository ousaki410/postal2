// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PartnerRadioPickup'
class PartnerRadioPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

defaultproperties
{
	BounceSound=Sound'MiscSounds.PickupSounds.BookDropping'
	ShortSleeveType=Class'PLPawns.PartnerRadioWeapon'
	bNoBotPickup=true
	MaxDesireability=-1.0000000
	InventoryType=Class'PLPawns.PartnerRadioWeapon'
	PickupMessage="You picked up a Radio."
	DrawType=8
	StaticMesh=StaticMesh'Boltons.cop_radio'
	CollisionRadius=35.0000000
	CollisionHeight=20.0000000
}
