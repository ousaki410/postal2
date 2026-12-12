Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.DoMugging.SetupGrabMoney'
function SetupGrabMoney()
{
	local @NULL mp;

	checkv = __NFUN_214__(__NFUN_215__(MyPawn.Location, InterestPawn.Location), float(2));
	// End:0x5B
	foreach __NFUN_321__(Class'Inventory.MoneyPickup', mp, 350.0000000, checkv)
	{
		// End:0x5A
		if(__NFUN_119__(mp, none))
		{
			Focus = mp;
		}		
	}	
	// End:0xA5
	if(__NFUN_119__(MoneyPickup(Focus), none))
	{
		bDontSetFocus = true;
		SetEndGoal(Focus, 50.0000000);
		SetNextState(__NFUN_284__(), 'PickingUpMoney');
		ScreamState = 0;
		GotoStateSave('RunToTarget');
	}
	return;
}
