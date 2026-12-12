Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.GaryGhostController.FadeOut.Tick'
event Tick()
{
	local float dt;

	i = 0;
	J0x07:

	// End:0x9C [Loop If]
	if(__NFUN_150__(i, Pawn.Skins.Length))
	{
		// End:0x92
		if(__NFUN_119__(ColorModifier(Pawn.Skins[i]), none))
		{
			ColorModifier(Pawn.Skins[i]).Color.A = byte(__NFUN_171__(float(128), __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_175__(Level.TimeSeconds, FadeOutStartTime), FadeOutDuration))));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	super(P2EAIController).Tick(dt);
	return;
}
