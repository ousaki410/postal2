Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_RemoveNonMoviePawns.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xBB
	if(__NFUN_255__(CenterTag, 'None'))
	{
		// End:0x31
		foreach C.__NFUN_304__(Class'Engine.Actor', CenterActor, CenterTag)
		{
			// End:0x31
			break;			
		}		
		// End:0xBB
		if(__NFUN_119__(CenterActor, none))
		{
			// End:0xBA
			foreach CenterActor.__NFUN_310__(Class'FPSGame.FPSPawn', checkpawn, CenterActor.CollisionRadius, CenterActor.Location)
			{
				// End:0xB9
				if(__NFUN_129__(checkpawn.bKeepForMovie))
				{
					// End:0xB9
					if(__NFUN_130__(__NFUN_119__(FPSController(checkpawn.Controller), none), __NFUN_176__(__NFUN_195__(), RemoveAmount)))
					{
						checkpawn.__NFUN_279__();
					}
				}				
			}			
		}
	}
	return false;
	return;
}
