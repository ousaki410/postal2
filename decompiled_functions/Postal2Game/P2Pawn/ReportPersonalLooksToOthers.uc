Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.ReportPersonalLooksToOthers'
function ReportPersonalLooksToOthers()
{
	local @NULL CheckP;

	// End:0x1A
	if(__NFUN_132__(__NFUN_152__(Health, 0), __NFUN_114__(Controller, none)))
	{
		return;
	}
	Loc = Location;
	__NFUN_184__(Loc.Z, CollisionHeight);
	// End:0xA6
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, ReportLooksRadius, Loc)
	{
		// End:0xA5
		if(__NFUN_130__(__NFUN_119__(CheckP, self), __NFUN_151__(CheckP.Health, 0)))
		{
			personc = PersonController(CheckP.Controller);
			// End:0xA5
			if(__NFUN_119__(personc, none))
			{
				personc.CheckObservePawnLooks(self);
			}
		}		
	}	
	return;
}
