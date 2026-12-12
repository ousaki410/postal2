Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CheckInventoryAfterItsTaken'
function CheckInventoryAfterItsTaken()
{
	local @NULL Inv;

	Inv = MyPawn.Inventory;
	J0x14:

	// End:0x8B [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x4B
		if(__NFUN_119__(P2Weapon(Inv), none))
		{
			P2Weapon(Inv).AfterItsTaken(MyPawn);			
		}
		else
		{
			// End:0x74
			if(__NFUN_119__(P2PowerupInv(Inv), none))
			{
				P2PowerupInv(Inv).AfterItsTaken(MyPawn);
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	MyPawn.Armor = 0.0000000;
	ResetHandsToggle();
	// End:0xB7
	if(__NFUN_119__(MyPawn, none))
	{
		SwitchToHands(true);
	}
	return;
}
