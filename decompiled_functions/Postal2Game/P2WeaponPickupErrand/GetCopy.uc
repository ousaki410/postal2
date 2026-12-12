Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickupErrand.GetCopy'
function GetCopy()
{
	local @NULL Other;

	Copy = Other.FindInventoryType(InventoryType);
	// End:0x47
	if(__NFUN_114__(Copy, none))
	{
		Copy = __NFUN_278__(InventoryType, Other,,, rot(0, 0, 0));
	}
	return;
}
