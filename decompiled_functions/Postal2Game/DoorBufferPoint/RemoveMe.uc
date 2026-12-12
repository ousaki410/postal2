Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorBufferPoint.RemoveMe'
function RemoveMe()
{
	local @NULL checkpawn;

	J0x00:
	// End:0x3E [Loop If]
	if(__NFUN_150__(i, PeopleWaiting.Length))
	{
		// End:0x2F
		if(__NFUN_119__(checkpawn, PeopleWaiting[i]))
		{
			__NFUN_165__(i);			
		}
		else
		{
			PeopleWaiting.Remove(i, 1);
		}
		// [Loop Continue]
		goto J0x00;
	}
	// End:0x54
	if(__NFUN_114__(CurrentUser, checkpawn))
	{
		CurrentUser = none;
	}
	// End:0x6C
	if(MyDoor.bClosed)
	{
		TellNextPersonToGo();
	}
	return;
}
