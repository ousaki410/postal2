Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ServerGetDown'
function ServerGetDown()
{
	local @NULL CheckP;

	// End:0x12
	if(__NFUN_114__(P2Pawn(Pawn), none))
	{
		return;
	}
	// End:0x2C
	if(__NFUN_114__(Level.Pauser, PlayerReplicationInfo))
	{
		return;
	}
	// End:0x1B1
	if(__NFUN_130__(__NFUN_129__(bStillTalking), __NFUN_119__(P2Pawn(Pawn).myDialog, none)))
	{
		// End:0xC3
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
		{
			SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lGetDown), 0.5000000);			
		}
		else
		{
			SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lGetDownMP), 0.5000000);
		}
		__NFUN_280__(SayTime, false);
		bStillTalking = true;
		bShoutGetDown = 0;
		peoplecount = 0;
		// End:0x1B0
		foreach __NFUN_310__(Class'FPSGame.FPSPawn', CheckP, 1800.0000000, Pawn.Location)
		{
			// End:0x1AF
			if(__NFUN_130__(__NFUN_119__(CheckP, Pawn), __NFUN_119__(LambController(CheckP.Controller), none)))
			{
				StateChange = 0;
				LambController(CheckP.Controller).RespondToTalker(MyPawn, P2Pawn(Enemy), 0, StateChange);
				__NFUN_165__(peoplecount);
			}			
		}		
	}
	return;
}
