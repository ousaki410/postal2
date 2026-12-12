Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.DoNonPlayerMugging.GrantMugeeCash'
function GrantMugeeCash()
{
	local @NULL thisinv;

	thisinv = InterestPawn.CreateInventoryByClass(Class'Inventory.MoneyInv', CreatedNow);
	GiveAmount = __NFUN_146__(__NFUN_167__(50), 10);
	pinv = P2PowerupInv(thisinv);
	// End:0x7B
	if(__NFUN_119__(pinv, none))
	{
		pinv.AddAmount(GiveAmount);
		// End:0x7B
		if(__NFUN_119__(InterestPawn, none))
		{
			InterestPawn.SelectedItem = pinv;
		}
	}
	return;
}
