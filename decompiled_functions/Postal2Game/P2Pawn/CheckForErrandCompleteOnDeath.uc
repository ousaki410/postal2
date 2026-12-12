Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.CheckForErrandCompleteOnDeath'
function CheckForErrandCompleteOnDeath()
{
	local @NULL Killer;

	// End:0xA4
	if(bUseForErrands)
	{
		checkg = P2GameInfoSingle(Level.Game);
		// End:0xA4
		if(__NFUN_119__(checkg, none))
		{
			// End:0x5D
			foreach __NFUN_313__(Class'Postal2Game.P2Player', p2p)
			{
				bCompleted = checkg.CheckForErrandCompletion(none, none, self, p2p, false);				
			}			
			// End:0x82
			if(__NFUN_119__(Killer, none))
			{
				usepawn = FPSPawn(Killer.Pawn);
			}
			TriggerEvent('DiedEarly', self, usepawn);
			// End:0xA4
			if(bCompleted)
			{
				bUseForErrands = false;
			}
		}
	}
	return;
}
