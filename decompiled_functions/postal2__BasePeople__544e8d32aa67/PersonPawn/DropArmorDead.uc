Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.DropArmorDead'
function DropArmorDead()
{
	local @NULL kInv;

	// End:0x7E
	if(__NFUN_177__(Armor, float(0)))
	{
		// End:0x44
		if(__NFUN_119__(P2Player(Controller), none))
		{
			kInv = KevlarInv(CreateInventoryByClass(P2Player(Controller).HudArmorClass));			
		}
		else
		{
			kInv = KevlarInv(CreateInventory("Inventory.KevlarInv"));
		}
		kInv.ArmorAmount = Armor;
	}
	return;
}
