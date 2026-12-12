Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.DoPlayerMugging.SwitchToPlayerMoney'
function SwitchToPlayerMoney()
{
	// End:0x63
	if(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(P2Player(InterestPawn.Controller), none)))
	{
		P2Player(InterestPawn.Controller).SwitchToThisPowerup(int(InterestInventoryClass.default.InventoryGroup), int(InterestInventoryClass.default.GroupOffset));
	}
	return;
}
