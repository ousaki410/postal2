Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrinePourFeederMP.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local @NULL ustm;

	super(Fluid).PostNetBeginPlay();
	// End:0x79
	if(__NFUN_119__(Pawn(Owner), none))
	{
		Pawn(Owner).bSteadyFiring = true;
		// End:0x76
		if(NotDedOnServer())
		{
			// End:0x46
			foreach __NFUN_313__(Class'FX.UrineStreamMP', ustm)
			{				
			}			
			// End:0x76
			if(__NFUN_114__(ustm, none))
			{
				ustm = __NFUN_278__(Class'FX.UrineStreamMP', Owner);
				ustm.__NFUN_298__(Owner);
			}
		}		
	}
	else
	{
		Destroyed();
	}
	return;
}
