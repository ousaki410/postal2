// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PartnerRadioPowerupInv'
class PartnerRadioPowerupInv extends OwnedInv
	hidecategories(Shadow);

state Activated
{
}

defaultproperties
{
	Hint1="Press %KEY_InventoryActivate% to order Dave to hold position."
	Hint2="Press %KEY_InventoryActivate% to order Dave to follow you."
	Hint3="Communicating..."
	PowerupName="Uncle Dave Radio"
	PowerupDesc="Use this to call out to Uncle Dave and have him either hold position or cover you."
	InventoryGroup=102
	GroupOffset=23
	Icon=Texture'AW7Tex.Icons.hud_copradio'
}
