Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.GaryGhost.PostBeginPlay'
simulated event PostBeginPlay()
{
	local @NULL CM;

	i = 0;
	J0x07:

	// End:0x58 [Loop If]
	if(__NFUN_150__(i, Skins.Length))
	{
		// End:0x4E
		if(__NFUN_119__(ColorModifier(Skins[i]), none))
		{
			ColorModifier(Skins[i]).Color.A = 128;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	super(AWPerson).PostBeginPlay();
	return;
}
