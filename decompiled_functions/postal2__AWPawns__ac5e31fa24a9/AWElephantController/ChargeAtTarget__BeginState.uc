Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantController.ChargeAtTarget.BeginState'
function BeginState()
{
	local @NULL p2p;

	super.BeginState();
	AWElephantPawn(MyPawn).StartRunningSound();
	// End:0x4D
	if(__NFUN_114__(DPlayer, none))
	{
		// End:0x4C
		foreach __NFUN_313__(Class'Postal2Game.P2Player', p2p)
		{
			// End:0x4B
			if(__NFUN_119__(p2p, none))
			{
				DPlayer = p2p;
			}			
		}		
	}
	// End:0xB4
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(MyShaker, none), __NFUN_119__(AWElephantPawn(Pawn), none)), AWElephantPawn(Pawn).bScreenShake))
	{
		MyShaker = __NFUN_278__(Class'AWPawns.AWElephantShake', Pawn);
		MyShaker.LinkToElephantAndPlayer(AWElephantPawn(Pawn), DPlayer);
	}
	return;
}
