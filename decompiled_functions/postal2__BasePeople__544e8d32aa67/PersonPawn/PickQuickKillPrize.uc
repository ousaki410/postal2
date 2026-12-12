Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.PickQuickKillPrize'
function PickQuickKillPrize()
{
	local int KillIndex;

	switch(KillIndex)
	{
		// End:0x21
		case 0:
			invclass = Class'Inventory.MoneyInv';
			Amount = 20;
			// End:0xC0
			break;
		// End:0x3A
		case 1:
			invclass = Class'Inventory.DonutInv';
			Amount = 1;
			// End:0xC0
			break;
		// End:0x54
		case 2:
			invclass = Class'Inventory.PizzaInv';
			Amount = 1;
			// End:0xC0
			break;
		// End:0x6E
		case 3:
			invclass = Class'Inventory.FastFoodInv';
			Amount = 1;
			// End:0xC0
			break;
		// End:0x89
		case 4:
			invclass = Class'Inventory.KevlarInv';
			Amount = 100;
			// End:0xC0
			break;
		// End:0xA3
		case 5:
			invclass = Class'Inventory.CrackInv';
			Amount = 1;
			// End:0xC0
			break;
		// End:0xBD
		case 6:
			invclass = Class'Inventory.CatnipInv';
			Amount = 1;
			// End:0xC0
			break;
		// End:0xFFFF
		default:
			break;
	}
	newone = __NFUN_278__(invclass, self);
	P2PowerupInv(newone).AddAmount(Amount);
	TossThisInventory(Vector(Rotation), newone);
	return;
}
