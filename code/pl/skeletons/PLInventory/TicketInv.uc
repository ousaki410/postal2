// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.TicketInv'
class TicketInv extends OwnedInv
	hidecategories(Shadow);

defaultproperties
{
	bCanThrow=false
	UseForErrands=1
	Hint1="Your number is 30, apparently."
	PowerupName="Waiting Room Ticket"
	PowerupDesc="Your number is 30, apparently!"
	InventoryGroup=102
	GroupOffset=18
	PickupClass=Class'PLInventory.TicketPickup'
	Icon=Texture'PL_PlaceholderTex.nssign.hud_ticket_placeholder'
}
