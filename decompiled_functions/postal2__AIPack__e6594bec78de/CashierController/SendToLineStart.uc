Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.SendToLineStart'
function SendToLineStart()
{
	local @NULL per;

	qp = QPoint(per.CurrentInterestPoint);
	// End:0xF0
	if(__NFUN_114__(per.Attacker, none))
	{
		// End:0xC6
		if(__NFUN_119__(qp, none))
		{
			endpt = __NFUN_215__(qp.Location, __NFUN_213__(__NFUN_174__(__NFUN_174__(qp.CollisionRadius, MyPawn.CollisionRadius), float(50)), qp.LineDirection));
			per.SetEndPoint(endpt, 50.0000000);
			per.SetNextState('WaitInQ');
			per.GotoStateSave('WalkInQ');			
		}
		else
		{
			// End:0xF0
			if(__NFUN_255__(per.__NFUN_284__(), 'CheckInterestForCommand'))
			{
				per.GotoStateSave('CheckInterestForCommand');
			}
		}
	}
	return;
}
