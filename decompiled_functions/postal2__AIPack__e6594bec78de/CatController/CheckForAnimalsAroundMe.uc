Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.CheckForAnimalsAroundMe'
function CheckForAnimalsAroundMe()
{
	local float RadCheck;

	closest = RadCheck;
	// End:0x197
	foreach __NFUN_312__(Class'Postal2Game.AnimalPawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0x196
		if(__NFUN_130__(__NFUN_548__(MyPawn.Location, CheckP.Location), __NFUN_119__(CheckP, MyPawn)))
		{
			Dist = __NFUN_225__(CheckP.Velocity);
			// End:0x196
			if(__NFUN_176__(Dist, __NFUN_171__(CheckP.WalkingPct, CheckP.GroundSpeed)))
			{
				// End:0xAE
				if(__NFUN_177__(__NFUN_195__(), 0.2000000))
				{					
					return;
				}
				// End:0x196
				if(__NFUN_130__(__NFUN_119__(AnimalController(CheckP.Controller), none), AnimalController(CheckP.Controller).ReadyForASniff(MyPawn)))
				{
					DangerPos = CheckP.Location;
					InterestPawn = CheckP;
					catbutt = CheckP.Location;
					catbutt = __NFUN_216__(catbutt, __NFUN_213__(__NFUN_171__(CheckP.CollisionRadius, 2.0000000), Vector(CheckP.Rotation)));
					SetEndPoint(catbutt, CheckP.CollisionRadius);
					SetNextState('DoButtSniffing');
					MyPawn.ChangeAnimation();
					GotoStateSave('WalkToCat');					
					return;
				}
			}
		}		
	}	
	return;
}
