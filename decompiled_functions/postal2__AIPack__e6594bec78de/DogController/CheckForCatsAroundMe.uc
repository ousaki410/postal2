Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.CheckForCatsAroundMe'
function CheckForCatsAroundMe()
{
	local float RadCheck;

	closest = RadCheck;
	// End:0xA0
	foreach __NFUN_312__(Class'Postal2Game.AnimalPawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0x9F
		if(__NFUN_130__(__NFUN_548__(MyPawn.Location, CheckP.Location), __NFUN_119__(CheckP, MyPawn)))
		{
			Dist = __NFUN_225__(CheckP.Velocity);
			// End:0x9F
			if(__NFUN_176__(Dist, __NFUN_171__(CheckP.WalkingPct, CheckP.GroundSpeed)))
			{
			}
		}		
	}	
	return;
}
