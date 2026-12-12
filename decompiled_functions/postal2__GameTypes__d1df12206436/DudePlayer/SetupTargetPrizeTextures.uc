Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SetupTargetPrizeTextures'
function SetupTargetPrizeTextures()
{
	local int Kills;

	// End:0x43
	if(__NFUN_151__(P2HUD(myHUD).TargetPrizes.Length, 0))
	{
		P2HUD(myHUD).TargetPrizes.Remove(0, P2HUD(myHUD).TargetPrizes.Length);
	}
	Kills = RadarTargetKills;
	J0x4E:

	// End:0x290 [Loop If]
	if(__NFUN_151__(Kills, 0))
	{
		pclass = none;
		switch(Kills)
		{
			// End:0x98
			case 1:
				pclass = Class<Powerups>(DynamicLoadObject("Inventory.DonutInv", Class'Core.Class'));
				// End:0x19A
				break;
			// End:0xCA
			case 2:
				pclass = Class<Powerups>(DynamicLoadObject("Inventory.PizzaInv", Class'Core.Class'));
				// End:0x19A
				break;
			// End:0xFF
			case 3:
				pclass = Class<Powerups>(DynamicLoadObject("Inventory.FastFoodInv", Class'Core.Class'));
				// End:0x19A
				break;
			// End:0x132
			case 5:
				pclass = Class<Powerups>(DynamicLoadObject("Inventory.KevlarInv", Class'Core.Class'));
				// End:0x19A
				break;
			// End:0x164
			case 8:
				pclass = Class<Powerups>(DynamicLoadObject("Inventory.CrackInv", Class'Core.Class'));
				// End:0x19A
				break;
			// End:0x197
			case 12:
				pclass = Class<Powerups>(DynamicLoadObject("Inventory.CatNipInv", Class'Core.Class'));
				// End:0x19A
				break;
			// End:0xFFFF
			default:
				break;
		}
		// End:0x286
		if(__NFUN_119__(pclass, none))
		{
			gettex = pclass.default.Icon;
			P2HUD(myHUD).TargetPrizes.Insert(P2HUD(myHUD).TargetPrizes.Length, 1);
			P2HUD(myHUD).TargetPrizes[__NFUN_147__(P2HUD(myHUD).TargetPrizes.Length, 1)] = gettex;
			CreatedNow = 0;
			p2inv = P2PowerupInv(MyPawn.CreateInventoryByClass(pclass, CreatedNow));
			// End:0x286
			if(__NFUN_130__(__NFUN_119__(p2inv, none), __NFUN_154__(int(CreatedNow), 0)))
			{
				p2inv.AddAmount(int(Class<P2PowerupPickup>(p2inv.PickupClass).default.AmountToAdd));
			}
		}
		__NFUN_166__(Kills);
		// [Loop Continue]
		goto J0x4E;
	}
	return;
}
