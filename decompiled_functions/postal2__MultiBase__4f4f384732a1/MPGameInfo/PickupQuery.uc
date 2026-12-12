Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameInfo.PickupQuery'
function PickupQuery()
{
	local @NULL Other;

	// End:0x39
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), GameRulesModifiers.OverridePickupQuery(Other, item, bAllowPickup)))
	{
		return __NFUN_154__(int(bAllowPickup), 1);
	}
	// End:0x74
	if(__NFUN_130__(__NFUN_119__(MpPawn(Other), none), __NFUN_129__(MpPawn(Other).IsInLoadout(item.InventoryType))))
	{
		return false;
	}
	// End:0x8D
	if(__NFUN_114__(Other.Inventory, none))
	{
		return true;		
	}
	else
	{
		return __NFUN_129__(Other.Inventory.HandlePickupQuery(item));
	}
	return;
}
