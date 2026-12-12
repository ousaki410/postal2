Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RecognizeAttacker.VisuallyFindPawn'
function VisuallyFindPawn()
{
	local @NULL LookActor;

	InterestPawn2 = none;
	// End:0x2E
	if(__NFUN_130__(__NFUN_119__(Attacker, none), Attacker.bPlayer))
	{
		bPlayerIsAttacker = true;
	}
	// End:0x184
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, CurrentFloat, checkpos)
	{
		// End:0x183
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_151__(CheckP.Health, 0)), __NFUN_119__(CheckP.Controller, none)), __NFUN_129__(FriendWithMe(CheckP))), __NFUN_129__(DudeDressedAsCop(CheckP))), __NFUN_132__(__NFUN_129__(CheckP.bPlayer), __NFUN_130__(CheckP.bPlayer, __NFUN_132__(__NFUN_129__(MyPawn.bPlayerIsFriend), bPlayerIsAttacker)))))
		{
			InterestPawn2 = CheckP;
			// End:0x16D
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(__NFUN_195__(), UseAttribute), __NFUN_177__(__NFUN_195__(), MyPawn.Psychic)), __NFUN_178__(__NFUN_195__(), CurrentDist)), __NFUN_119__(CheckP, Focus)))
			{				
				return CheckP;
				// End:0x183
				continue;
			}
			// End:0x183
			if(__NFUN_114__(CheckP, LookActor))
			{				
				return LookActor;
			}
		}		
	}	
	return InterestPawn2;
	return;
}
