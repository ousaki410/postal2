Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.CheckSpeakerState'
function CheckSpeakerState()
{
	local @NULL A;

	ST = super(P2Player).CheckSpeakerState(A);
	// End:0x14D
	if(__NFUN_130__(__NFUN_119__(A, none), __NFUN_132__(__NFUN_132__(__NFUN_154__(ST, 3), __NFUN_154__(ST, 0)), __NFUN_154__(ST, 1))))
	{
		P = P2Pawn(Pawn);
		S = P2Pawn(A);
		// End:0x71
		if(__NFUN_114__(S, none))
		{
			return 0;
		}
		CC = CashierController(S.Controller);
		// End:0x107
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(CC, none)), __NFUN_132__(__NFUN_114__(CC.InterestPawn, P), __NFUN_130__(__NFUN_114__(CC.InterestPawn, none), __NFUN_114__(CC.PossibleCutter, P)))), __NFUN_114__(CC.Attacker, none)))
		{
			return 1;			
		}
		else
		{
			// End:0x14D
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(CC, none)), __NFUN_132__(__NFUN_119__(CC.InterestPawn, none), __NFUN_119__(CC.PossibleCutter, none))))
			{
				return 0;
			}
		}
	}
	return ST;
	return;
}
