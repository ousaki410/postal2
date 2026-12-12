Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.TryToGreetPasserby'
function TryToGreetPasserby()
{
	local @NULL Passerby;

	// End:0xA1
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bIsCop, __NFUN_129__(bHiToCop)), __NFUN_176__(__NFUN_225__(__NFUN_216__(Passerby.Location, MyPawn.Location)), float(700))), __NFUN_129__(MyPawn.__NFUN_303__('Police'))))
	{
		// End:0x9E
		if(__NFUN_119__(Attacker, Passerby))
		{
			Focus = Passerby;
			// End:0x89
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			GotoStateSave('GreetDudeCop');
			StateChange = 1;
			return;
		}		
	}
	else
	{
		// End:0x11D
		if(__NFUN_130__(bIsGimp, __NFUN_176__(__NFUN_225__(__NFUN_216__(Passerby.Location, MyPawn.Location)), float(1024))))
		{
			// End:0x11A
			if(__NFUN_119__(Attacker, Passerby))
			{
				Focus = Passerby;
				// End:0x105
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				GotoStateSave('GreetGimp');
				StateChange = 1;
				return;
			}			
		}
		else
		{
			// End:0x142
			if(__NFUN_119__(P2Pawn(Passerby), none))
			{
				StartConversation(P2Pawn(Passerby), StateChange);
			}
		}
	}
	return;
}
