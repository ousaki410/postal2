Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.TryDoorThisSide'
function TryDoorThisSide()
{
	local bool LockedThisSide;

	// End:0x72
	if(__NFUN_130__(__NFUN_151__(int(BoardNum), 0), __NFUN_242__(BoardsOnBack, BackSide)))
	{
		i = 0;
		J0x27:

		// End:0x52 [Loop If]
		if(__NFUN_130__(__NFUN_154__(int(HasBoard[i]), 0), __NFUN_150__(i, 3)))
		{
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x27;
		}
		// End:0x6F
		if(__NFUN_150__(i, 3))
		{
			return KnockOffBoard(i, Other);
		}		
	}
	else
	{
		// End:0xFD
		if(LockedThisSide)
		{
			// End:0xE5
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)), Pawn(Other).Controller.bIsPlayer))
			{
				__NFUN_264__(CantOpenSound,, 1.5000000,, 1200.0000000, __NFUN_174__(0.5000000, __NFUN_195__()));
			}
			WaitTime = 2.0000000;
			AllowOpenTry = false;
			return false;			
		}
		else
		{
			// End:0x111
			if(__NFUN_242__(StaysLocked, false))
			{
				LockedOtherSide = 0;
			}
			return true;
		}
	}
	return;
}
