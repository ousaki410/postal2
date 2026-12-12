Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.CheckForEnemies'
function CheckForEnemies()
{
	local float RadCheck;

	usegang = MyPawn.HateGangTag;
	// End:0x22
	if(__NFUN_122__(usegang, ""))
	{
		return;
	}
	closest = RadCheck;
	// End:0xE4
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0xE3
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_122__(CheckP.Gang, usegang), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_119__(CheckP, MyPawn)))
		{
			Dist = __NFUN_225__(CheckP.Velocity);
			// End:0xE3
			if(__NFUN_176__(Dist, closest))
			{
				AttackMe = CheckP;
			}
		}		
	}	
	// End:0x10E
	if(__NFUN_119__(AttackMe, none))
	{
		SetAttacker(AttackMe);
		SetNextState('AttackTarget');
		StateChange = 1;
	}
	return;
}
