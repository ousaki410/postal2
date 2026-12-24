// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.BoltonEditorPickup'
class BoltonEditorPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

defaultproperties
{
	BounceSound=Sound'MiscSounds.Props.woodhitsground1'
	ShortSleeveType=Class'PLInventory.BoltonEditor'
	InventoryType=Class'PLInventory.BoltonEditor'
	PickupMessage="You picked up a Bolton Editor"
	DrawType=8
	StaticMesh=StaticMesh'TP_Weapons.Clipboard3'
}
