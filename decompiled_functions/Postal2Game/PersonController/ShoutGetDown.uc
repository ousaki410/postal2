Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShoutGetDown'
function ShoutGetDown()
{
	local @NULL ShoutPos;

	peoplecount = 0;
	// End:0xF7
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 1000.0000000, ShoutPos)
	{
		// End:0xF6
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_119__(CheckP, Attacker)), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)))
		{
			// End:0xA3
			if(__NFUN_130__(__NFUN_114__(Shoutee, none), __NFUN_129__(SameGang(CheckP))))
			{
				Shoutee = CheckP;
			}
			lambc = LambController(CheckP.Controller);
			// End:0xEF
			if(__NFUN_119__(lambc, none))
			{
				StateChange = 0;
				lambc.RespondToTalker(MyPawn, Attacker, 0, StateChange);
			}
			__NFUN_165__(peoplecount);
		}		
	}	
	// End:0x144
	if(__NFUN_132__(__NFUN_151__(peoplecount, 0), bShoutAnyway))
	{
		PrintDialogue("Get Down!");
		SayTime = Say(MyPawn.myDialog.lGetDown);
		return true;
	}
	return false;
	return;
}
