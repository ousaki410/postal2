Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pickup.BotDesireability'
function BotDesireability()
{
	local @NULL Bot;

	desire = MaxDesireability;
	// End:0x9A
	if(__NFUN_176__(RespawnTime, float(10)))
	{
		AlreadyHas = Bot.FindInventoryType(InventoryType);
		// End:0x9A
		if(__NFUN_119__(AlreadyHas, none))
		{
			// End:0x73
			if(__NFUN_119__(Inventory, none))
			{
				// End:0x70
				if(__NFUN_152__(Inventory.Charge, AlreadyHas.Charge))
				{
					return -1.0000000;
				}				
			}
			else
			{
				// End:0x9A
				if(__NFUN_152__(InventoryType.default.Charge, AlreadyHas.Charge))
				{
					return -1.0000000;
				}
			}
		}
	}
	return desire;
	return;
}
