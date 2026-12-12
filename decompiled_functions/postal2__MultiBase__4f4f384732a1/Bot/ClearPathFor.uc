Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.ClearPathFor'
function ClearPathFor()
{
	local @NULL C;

	// End:0x1C
	if(AdjustAround(C.Pawn))
	{
		return;		
	}
	else
	{
		// End:0x3C
		if(__NFUN_119__(Enemy, none))
		{
			// End:0x39
			if(__NFUN_514__(Enemy))
			{
				__NFUN_113__('TacticalMove');
			}			
		}
		else
		{
			DirectedWander(__NFUN_226__(__NFUN_216__(Pawn.Location, C.Pawn.Location)));
		}
	}
	return;
}
