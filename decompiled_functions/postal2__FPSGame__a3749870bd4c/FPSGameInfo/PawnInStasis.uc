Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.PawnInStasis'
function PawnInStasis()
{
	local @NULL CheckP;

	return;
	__NFUN_165__(StasisPawns);
	Pct = __NFUN_172__(float(StasisPawns), float(LivePawns));
	// End:0xF4
	if(__NFUN_177__(Pct, MaxStasisPercent))
	{
		pickhim = __NFUN_167__(StasisPawns);
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " guy to bring out of stasis "), string(pickhim)), " and putting him in stasis "), string(CheckP)));
		// End:0xF3
		foreach __NFUN_304__(Class'FPSGame.FPSPawn', remp)
		{
			// End:0xF2
			if(remp.Controller.bStasis)
			{
				// End:0xEB
				if(__NFUN_154__(i, pickhim))
				{
					FPSController(remp.Controller).ReviveFromStasis();					
					return;
				}
				__NFUN_165__(i);
			}			
		}		
	}
	return;
}
