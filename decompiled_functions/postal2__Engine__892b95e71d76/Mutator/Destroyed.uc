Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mutator.Destroyed'
function Destroyed()
{
	local @NULL M;

	// End:0x3D
	if(__NFUN_114__(Level.Game.BaseMutator, self))
	{
		Level.Game.BaseMutator = NextMutator;		
	}
	else
	{
		M = Level.Game.BaseMutator;
		J0x5A:

		// End:0xA7 [Loop If]
		if(__NFUN_119__(M, none))
		{
			// End:0x90
			if(__NFUN_114__(M.NextMutator, self))
			{
				M.NextMutator = NextMutator;
				// [Explicit Break]
				goto J0xA7;
			}
			M = M.NextMutator;
			// [Loop Continue]
			goto J0x5A;
		}
	}
	J0xA7:

	super(Actor).Destroyed();
	return;
}
