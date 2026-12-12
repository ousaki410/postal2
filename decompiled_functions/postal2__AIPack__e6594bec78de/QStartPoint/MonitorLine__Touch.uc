Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.MonitorLine.Touch'
function Touch()
{
	local @NULL Other;

	// End:0xCB
	if(__NFUN_151__(UsingMeAsStand, -1))
	{
		p2p = P2Pawn(Other);
		// End:0xCB
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_132__(p2p.bPlayer, __NFUN_130__(__NFUN_119__(PersonController(p2p.Controller), none), __NFUN_114__(PersonController(p2p.Controller).CurrentInterestPoint, self)))), __NFUN_151__(MyOperators.Length, 0)))
		{
			SetActive(true);
			// End:0xCB
			if(__NFUN_114__(MyOperators[CurrentOperatorI].Attacker, none))
			{
				MyOperators[CurrentOperatorI].HandleThisPerson(P2Pawn(Other));
			}
		}
	}
	return;
}
