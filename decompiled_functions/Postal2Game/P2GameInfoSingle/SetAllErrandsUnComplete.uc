Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetAllErrandsUnComplete'
exec function SetAllErrandsUnComplete()
{
	local int i;

	// End:0x17
	if(__NFUN_129__(GetPlayer().DebugEnabled()))
	{
		return;
	}
	__NFUN_231__("CHEAT: SetAllErrandsUnComplete()");
	i = 0;
	J0x42:

	// End:0xB5 [Loop If]
	if(__NFUN_150__(i, Days.Length))
	{
		j = 0;
		J0x59:

		// End:0xAB [Loop If]
		if(__NFUN_150__(j, Days[i].Errands.Length))
		{
			Days[i].Errands[j].ForceUnCompletion(TheGameState);
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x59;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x42;
	}
	TheGameState.CompletedErrands.Remove(0, TheGameState.CompletedErrands.Length);
	return;
}
