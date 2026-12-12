Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Ammo.BotDesireability'
function BotDesireability()
{
	local @NULL Bot;

	AlreadyHas = Ammunition(Bot.FindInventoryType(InventoryType));
	// End:0x37
	if(__NFUN_114__(AlreadyHas, none))
	{
		return __NFUN_171__(0.3500000, MaxDesireability);
	}
	// End:0x51
	if(__NFUN_154__(AlreadyHas.AmmoAmount, 0))
	{
		return MaxDesireability;
	}
	// End:0x78
	if(__NFUN_153__(AlreadyHas.AmmoAmount, AlreadyHas.MaxAmmo))
	{
		return -1.0000000;
	}
	return __NFUN_171__(MaxDesireability, __NFUN_244__(1.0000000, __NFUN_172__(__NFUN_171__(0.1500000, float(AmmoAmount)), float(AlreadyHas.AmmoAmount))));
	return;
}
