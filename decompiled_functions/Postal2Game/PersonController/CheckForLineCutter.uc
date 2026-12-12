Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckForLineCutter'
function CheckForLineCutter()
{
	local @NULL Other;

	// End:0x206
	if(__NFUN_119__(Other, none))
	{
		// End:0x143
		if(__NFUN_130__(__NFUN_119__(InterestPawn, Other), __NFUN_119__(InterestPawn2, Other)))
		{
			// End:0x140
			if(__NFUN_132__(Other.bPlayer, __NFUN_130__(__NFUN_119__(PersonController(Other.Controller), none), __NFUN_114__(PersonController(Other.Controller).CurrentInterestPoint, CurrentInterestPoint))))
			{
				// End:0xE8
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_155__(int(QLineStatus), int(1))), __NFUN_132__(__NFUN_151__(YourNewSpot, StateCount), __NFUN_119__(InterestPawn, Other))))
				{
					MyPawn.SetMood(4, 1.0000000);
					Focus = Other;
					Cutter = 1;
				}
				// End:0x135
				if(__NFUN_132__(__NFUN_114__(PersonController(Other.Controller), none), __NFUN_155__(int(PersonController(Other.Controller).QLineStatus), int(1))))
				{
					InterestPawn = Other;
				}
				InterestPawn2 = Other;
			}			
		}
		else
		{
			// End:0x1AE
			if(__NFUN_130__(__NFUN_119__(PersonController(Other.Controller), none), __NFUN_154__(int(PersonController(Other.Controller).QLineStatus), int(2))))
			{
				MyPawn.SetMood(4, 1.0000000);
				Focus = Other;
				Cutter = 1;
			}
			// End:0x1FB
			if(__NFUN_132__(__NFUN_114__(PersonController(Other.Controller), none), __NFUN_155__(int(PersonController(Other.Controller).QLineStatus), int(1))))
			{
				InterestPawn = Other;
			}
			InterestPawn2 = Other;
		}
	}
	return;
}
