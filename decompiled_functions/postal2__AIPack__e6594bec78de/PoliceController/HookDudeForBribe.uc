Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.HookDudeForBribe'
function HookDudeForBribe()
{
	// End:0xA2
	if(__NFUN_130__(__NFUN_119__(P2Player(Attacker.Controller), none), MyPawn.bTeamLeader))
	{
		P2Player(Attacker.Controller).InterestPawn = MyPawn;
		// End:0xA2
		if(__NFUN_130__(__NFUN_129__(OtherCopsAround()), bRejectedBribe))
		{
			P2Player(Attacker.Controller).SwitchToThisPowerup(int(Class'Inventory.MoneyInv'.default.InventoryGroup), int(Class'Inventory.MoneyInv'.default.GroupOffset));
		}
	}
	return;
}
