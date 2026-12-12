Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedSequence.PostBeginPlay'
function PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	i = 0;
	J0x0D:

	// End:0x5D [Loop If]
	if(__NFUN_150__(i, Actions.Length))
	{
		// End:0x53
		if(__NFUN_130__(__NFUN_119__(Actions[i], none), Actions[i].bRequiresValidGameInfo))
		{
			bRequiresValidGameInfo = true;
			// [Explicit Break]
			goto J0x5D;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	J0x5D:

	return;
}
