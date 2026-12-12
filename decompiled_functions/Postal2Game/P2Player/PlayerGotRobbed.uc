Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerGotRobbed'
function PlayerGotRobbed()
{
	local Class ItemToSteal;

	Robber = RobbedInv(MyPawn.CreateInventoryByClass(Class'Postal2Game.RobbedInv'));
	Inv = Pawn.Inventory;
	J0x33:

	// End:0xE4 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		NextInv = Inv.Inventory;
		// End:0xD6
		if(__NFUN_132__(__NFUN_114__(Inv.Class, ItemToSteal), bTakeEverything))
		{
			// End:0x95
			if(__NFUN_114__(Pawn.Weapon, Inv))
			{
				bPawnWeaponStolen = true;
			}
			// End:0xC8
			if(Robber.StealThisItem(Inv, MyPawn))
			{
				Inv = Pawn.Inventory;				
			}
			else
			{
				Inv = NextInv;
			}			
		}
		else
		{
			Inv = NextInv;
		}
		// [Loop Continue]
		goto J0x33;
	}
	// End:0xF4
	if(bPawnWeaponStolen)
	{
		ToggleToHands(true);
	}
	return;
}
