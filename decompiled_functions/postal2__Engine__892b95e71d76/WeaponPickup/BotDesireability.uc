Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.WeaponPickup.BotDesireability'
function BotDesireability()
{
	local @NULL Bot;

	desire = __NFUN_174__(MaxDesireability, Bot.Controller.AdjustDesireFor(self));
	AlreadyHas = Weapon(Bot.FindInventoryType(InventoryType));
	// End:0x178
	if(__NFUN_119__(AlreadyHas, none))
	{
		// End:0xBA
		if(__NFUN_130__(__NFUN_176__(RespawnTime, float(10)), __NFUN_132__(__NFUN_132__(bHidden, __NFUN_114__(AlreadyHas.AmmoType, none)), __NFUN_150__(AlreadyHas.AmmoType.AmmoAmount, AlreadyHas.AmmoType.MaxAmmo))))
		{
			return 0.0000000;
		}
		// End:0xEA
		if(__NFUN_130__(bWeaponStay, __NFUN_132__(__NFUN_114__(Inventory, none), Inventory.bTossedOut)))
		{
			return 0.0000000;
		}
		// End:0x172
		if(AlreadyHas.HasAmmo())
		{
			return __NFUN_245__(__NFUN_171__(0.2500000, desire), __NFUN_171__(AlreadyHas.AmmoType.PickupClass.default.MaxDesireability, __NFUN_244__(1.0000000, __NFUN_172__(__NFUN_171__(0.1500000, float(AlreadyHas.AmmoType.MaxAmmo)), float(AlreadyHas.AmmoType.AmmoAmount)))));			
		}
		else
		{
			return 0.0500000;
		}
	}
	// End:0x1BC
	if(__NFUN_132__(__NFUN_114__(Bot.Weapon, none), __NFUN_178__(Bot.Weapon.AIRating, 0.4000000)))
	{
		return __NFUN_171__(2.0000000, desire);
	}
	return desire;
	return;
}
