Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.PickupQuery'
function PickupQuery()
{
	local @NULL Other;

	// End:0x39
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), GameRulesModifiers.OverridePickupQuery(Other, item, bAllowPickup)))
	{
		return __NFUN_154__(int(bAllowPickup), 1);
	}
	// End:0x52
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
