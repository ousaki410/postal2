Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorBufferPoint.TellNextPersonToGo'
function TellNextPersonToGo()
{
	local bool ReturnValue;

	// End:0x41
	if(__NFUN_119__(CurrentUser, none))
	{
		// End:0x3A
		if(__NFUN_130__(__NFUN_151__(CurrentUser.Health, 0), __NFUN_129__(CurrentUser.bIsDeathCrawling)))
		{
			return true;			
		}
		else
		{
			CurrentUser = none;
		}
	}
	J0x41:

	// End:0x144 [Loop If]
	if(__NFUN_150__(i, PeopleWaiting.Length))
	{
		checkpawn = PeopleWaiting[i];
		cont = PersonController(checkpawn.Controller);
		// End:0xBD
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(cont, none), __NFUN_152__(checkpawn.Health, 0)), checkpawn.bIsDeathCrawling))
		{
			UnTouch(checkpawn);
			return false;
		}
		StateChange = 0;
		cont.CheckToUseDoor(StateChange);
		// End:0x13A
		if(__NFUN_154__(int(StateChange), 1))
		{
			CurrentUser = checkpawn;
			PeopleWaiting.Remove(i, 1);
			// End:0x127
			if(__NFUN_177__(__NFUN_225__(__NFUN_216__(CurrentUser.Location, Location)), CollisionRadius))
			{
				__NFUN_280__(4.0000000, false);
			}
			// End:0x138
			if(__NFUN_151__(PeopleWaiting.Length, 0))
			{
				return true;
				// [Explicit Continue]
				goto J0x13A;
			}
			return false;
		}
		J0x13A:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x41;
	}
	return false;
	return;
}
