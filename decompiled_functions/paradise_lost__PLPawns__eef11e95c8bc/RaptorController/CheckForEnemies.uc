Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.CheckForEnemies'
function CheckForEnemies()
{
	local float RadCheck;

	closest = RadCheck;
	// End:0xCB
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0xCA
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(SameGang(CheckP)), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_119__(CheckP, MyPawn)), __NFUN_119__(CheckP, Hero)))
		{
			Dist = __NFUN_225__(CheckP.Velocity);
			// End:0xCA
			if(__NFUN_176__(Dist, closest))
			{
				AttackMe = CheckP;
			}
		}		
	}	
	// End:0xF5
	if(__NFUN_119__(AttackMe, none))
	{
		SetAttacker(AttackMe);
		SetNextState('RecognizeTarget');
		StateChange = 1;
	}
	return;
}
