Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_KillPawns.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x94
	foreach C.__NFUN_313__(Class'Engine.Pawn', Killed, KillTag)
	{
		Killed.Died(none, DamageType, C.Instigator.Location);
		// End:0x93
		if(__NFUN_130__(bExplodeHead, __NFUN_119__(FPSPawn(Killed), none)))
		{
			FPSPawn(Killed).ExplodeHead(vect(0.0000000, 0.0000000, 0.0000000), vect(0.0000000, 0.0000000, 0.0000000));
		}		
	}	
	return false;
	return;
}
