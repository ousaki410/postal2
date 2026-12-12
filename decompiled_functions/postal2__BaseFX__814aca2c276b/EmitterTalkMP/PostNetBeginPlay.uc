Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.EmitterTalkMP.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local @NULL em;

	super(Actor).PostNetBeginPlay();
	// End:0x6E
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x6D
		foreach __NFUN_313__(Class'Engine.Emitter', em)
		{
			// End:0x6C
			if(__NFUN_114__(em, Owner))
			{
				// End:0x60
				if(__NFUN_255__(GoHereState, 'None'))
				{
					em.__NFUN_113__(GoHereState);
					// End:0x6C
					continue;
				}
				em.__NFUN_279__();
			}			
		}		
	}
	return;
}
