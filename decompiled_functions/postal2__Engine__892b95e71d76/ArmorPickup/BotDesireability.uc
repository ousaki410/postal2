Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.ArmorPickup.BotDesireability'
function BotDesireability()
{
	local @NULL Bot;

	desire = MaxDesireability;
	// End:0xA2
	if(__NFUN_176__(RespawnTime, float(10)))
	{
		bChecked = true;
		AlreadyHas = Bot.FindInventoryType(InventoryType);
		// End:0xA2
		if(__NFUN_119__(AlreadyHas, none))
		{
			// End:0x7B
			if(__NFUN_119__(Inventory, none))
			{
				// End:0x78
				if(__NFUN_152__(Inventory.Charge, AlreadyHas.Charge))
				{
					return -1.0000000;
				}				
			}
			else
			{
				// End:0xA2
				if(__NFUN_152__(InventoryType.default.Charge, AlreadyHas.Charge))
				{
					return -1.0000000;
				}
			}
		}
	}
	// End:0xCC
	if(__NFUN_129__(bChecked))
	{
		AlreadyHasArmor = Armor(Bot.FindInventoryType(InventoryType));
	}
	// End:0x10A
	if(__NFUN_119__(AlreadyHasArmor, none))
	{
		__NFUN_182__(desire, __NFUN_175__(float(1), __NFUN_171__(float(__NFUN_144__(AlreadyHasArmor.Charge, AlreadyHasArmor.ArmorAbsorption)), 0.0000300)));
	}
	// End:0x15E
	if(__NFUN_119__(Armor(Inventory), none))
	{
		__NFUN_182__(desire, __NFUN_171__(float(Inventory.Charge), 0.0050000));
		__NFUN_182__(desire, __NFUN_171__(float(Armor(Inventory).ArmorAbsorption), 0.0100000));		
	}
	else
	{
		__NFUN_182__(desire, __NFUN_171__(float(InventoryType.default.Charge), 0.0050000));
		__NFUN_182__(desire, __NFUN_171__(float(Class<Armor>(InventoryType).default.ArmorAbsorption), 0.0100000));
	}
	return desire;
	return;
}
