Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.ReportPlayerLooksToOthers'
function ReportPlayerLooksToOthers()
{
	local array<@NULL> PawnsAroundMe;

	// End:0x1A
	if(__NFUN_132__(__NFUN_152__(Health, 0), __NFUN_114__(Controller, none)))
	{
		return;
	}
	Loc = Location;
	__NFUN_184__(Loc.Z, CollisionHeight);
	// End:0x200
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		// End:0x18F
		if(bRecordPawns)
		{
			// End:0x8E
			if(__NFUN_151__(PawnsAroundMe.Length, 0))
			{
				PawnsAroundMe.Remove(0, PawnsAroundMe.Length);
			}
			AboveMe = Location;
			__NFUN_184__(AboveMe.Z, float(1024));
			// End:0xC7
			if(__NFUN_548__(Location, AboveMe))
			{
				InDoors = 0;				
			}
			else
			{
				InDoors = 1;
			}
			// End:0x18B
			foreach __NFUN_321__(Class'Postal2Game.P2Pawn', CheckP, ReportLooksRadius, Loc)
			{
				// End:0x18A
				if(__NFUN_130__(__NFUN_119__(CheckP, self), __NFUN_151__(CheckP.Health, 0)))
				{
					// End:0x156
					if(__NFUN_130__(__NFUN_119__(CheckP.Controller, none), __NFUN_129__(CheckP.bNoRadar)))
					{
						PawnsAroundMe.Insert(PawnsAroundMe.Length, 1);
						PawnsAroundMe[__NFUN_147__(PawnsAroundMe.Length, 1)] = CheckP;
					}
					personc = PersonController(CheckP.Controller);
					// End:0x18A
					if(__NFUN_119__(personc, none))
					{
						personc.CheckObservePawnLooks(self);
					}
				}				
			}						
		}
		else
		{
			// End:0x1FF
			foreach __NFUN_321__(Class'Postal2Game.P2Pawn', CheckP, ReportLooksRadius, Loc)
			{
				// End:0x1FE
				if(__NFUN_130__(__NFUN_119__(CheckP, self), __NFUN_151__(CheckP.Health, 0)))
				{
					personc = PersonController(CheckP.Controller);
					// End:0x1FE
					if(__NFUN_119__(personc, none))
					{
						personc.CheckObservePawnLooks(self);
					}
				}				
			}			
		}
	}
	return;
}
