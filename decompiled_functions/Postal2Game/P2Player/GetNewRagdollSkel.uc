Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.GetNewRagdollSkel'
simulated function GetNewRagdollSkel()
{
	local @NULL NewPawn;

	// End:0x3D
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).bForbidRagdolls))
	{
		return none;
	}
	i = 0;
	J0x44:

	// End:0x114 [Loop If]
	if(__NFUN_150__(i, RagdollPawns.Length))
	{
		// End:0x6D
		if(__NFUN_114__(RagdollPawns[i], none))
		{
			bEmpty = true;
		}
		// End:0x10A
		if(__NFUN_132__(bEmpty, RagdollPawns[i].FinishedWithRagdoll()))
		{
			// End:0xB0
			if(__NFUN_129__(bEmpty))
			{
				RagdollPawns[i].UnhookRagdoll();
			}
			RagdollPawns[i] = NewPawn;
			RagdollPawns[i].RagDollStartTime = Level.TimeSeconds;
			RagdollSkels[i].KSkeleton = skelname;
			return RagdollSkels[i];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x44;
	}
	return none;
	return;
}
