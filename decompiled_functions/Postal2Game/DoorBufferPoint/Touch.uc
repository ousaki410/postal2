Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorBufferPoint.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(MyDoor, none))
	{
		return;
	}
	// End:0x31
	if(__NFUN_129__(MyDoor.ClearShotToDoor(Other.Location)))
	{
		return;
	}
	checkpawn = P2Pawn(Other);
	// End:0x156
	if(__NFUN_119__(checkpawn, none))
	{
		bStasis = false;
		cont = PersonController(checkpawn.Controller);
		// End:0x156
		if(__NFUN_119__(cont, none))
		{
			// End:0x8E
			if(__NFUN_129__(cont.CheckForNormalDoorUse()))
			{
				return;
			}
			// End:0xAF
			if(__NFUN_151__(PeopleWaiting.Length, MaxAllowed))
			{
				cont.TryToSendAway();
				return;
			}
			// End:0x128
			if(__NFUN_130__(__NFUN_132__(__NFUN_119__(CurrentUser, none), __NFUN_151__(PeopleWaiting.Length, 0)), __NFUN_119__(CurrentUser, checkpawn)))
			{
				// End:0x125
				if(cont.PrepToWaitOnDoor(self))
				{
					// End:0x125
					if(__NFUN_129__(AlreadyInList(checkpawn)))
					{
						ct = PeopleWaiting.Length;
						PeopleWaiting.Insert(ct, 1);
						PeopleWaiting[ct] = checkpawn;
					}
				}				
			}
			else
			{
				// End:0x156
				if(__NFUN_119__(checkpawn, CurrentUser))
				{
					CurrentUser = checkpawn;
					cont.CheckToUseDoor(StateChange);
				}
			}
		}
	}
	return;
}
