Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RecognizeAttacker.NumberOfPeopleAround'
function NumberOfPeopleAround()
{
	local @NULL Loc;

	Count = 0;
	// End:0x103
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, CurrentFloat, Loc)
	{
		// End:0x102
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_151__(CheckP.Health, 0)), __NFUN_119__(CheckP.Controller, none)), __NFUN_132__(__NFUN_114__(P2Pawn(CheckP), none), __NFUN_130__(__NFUN_129__(P2Pawn(CheckP).bAuthorityFigure), __NFUN_129__(SameGang(CheckP))))), __NFUN_129__(DudeDressedAsCop(CheckP))), __NFUN_129__(__NFUN_130__(MyPawn.bPlayerIsFriend, CheckP.bPlayer))))
		{
			__NFUN_165__(Count);
		}		
	}	
	return Count;
	return;
}
