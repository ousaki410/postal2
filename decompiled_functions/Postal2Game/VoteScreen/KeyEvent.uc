Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.VoteScreen.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x68
	if(__NFUN_130__(__NFUN_154__(int(Action), int(4)), __NFUN_132__(__NFUN_154__(int(Key), int(240)), __NFUN_154__(int(Key), int(241)))))
	{
		Class'UWindow.JoyMouseInteraction'.static.StaticMoveMouse(ViewportOwner.Actor, Key, Action, Delta);
		bHandled = true;
	}
	// End:0x105
	if(__NFUN_130__(__NFUN_154__(int(Action), int(1)), __NFUN_129__(bButtonPressed)))
	{
		// End:0x102
		if(bAllowNextPunch)
		{
			// End:0x102
			if(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(Key), int(2)), __NFUN_154__(int(Key), int(1))), __NFUN_130__(__NFUN_153__(int(Key), int(200)), __NFUN_152__(int(Key), int(215)))))
			{
				bButtonPressed = true;
				bPunchedBallot = true;
				bAllowNextPunch = false;
				__NFUN_165__(PunchCount);
				__NFUN_113__('GotPunch');
				bHandled = true;
			}
		}		
	}
	else
	{
		// End:0x176
		if(__NFUN_130__(__NFUN_154__(int(Action), int(3)), bButtonPressed))
		{
			// End:0x176
			if(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(Key), int(2)), __NFUN_154__(int(Key), int(1))), __NFUN_130__(__NFUN_153__(int(Key), int(200)), __NFUN_152__(int(Key), int(215)))))
			{
				bButtonPressed = false;
				bHandled = true;
			}
		}
	}
	return bHandled;
	return;
}
