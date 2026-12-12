Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.TreeKActor.AcceptBump'
function AcceptBump()
{
	local @NULL BumperPawn;

	// End:0x0D
	if(__NFUN_114__(BumperPawn, none))
	{
		return false;
	}
	// End:0x5E
	if(__NFUN_119__(PawnBumpFilter, none))
	{
		// End:0x43
		if(__NFUN_129__(bBlockBumpFilter))
		{
			// End:0x40
			if(__NFUN_129__(__NFUN_258__(BumperPawn.Class, PawnBumpFilter)))
			{
				return false;
			}			
		}
		else
		{
			// End:0x5E
			if(__NFUN_258__(BumperPawn.Class, PawnBumpFilter))
			{
				return false;
			}
		}
	}
	// End:0xE2
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(BumperPawn.Controller.__NFUN_281__('Attacking')), __NFUN_129__(BumperPawn.Controller.__NFUN_281__('RunToTarget'))), __NFUN_129__(BumperPawn.Controller.__NFUN_281__('Rampaging'))), __NFUN_129__(BumperPawn.Controller.__NFUN_281__('ChargeAtTarget'))))
	{
		return false;
	}
	return bPawnMovesMe;
	return;
}
