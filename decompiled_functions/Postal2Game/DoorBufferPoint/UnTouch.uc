Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorBufferPoint.UnTouch'
function UnTouch()
{
	local @NULL Other;

	checkpawn = P2Pawn(Other);
	// End:0x6A
	if(__NFUN_119__(checkpawn, none))
	{
		// End:0x49
		if(__NFUN_114__(checkpawn, CurrentUser))
		{
			CurrentUser = none;
			// End:0x49
			if(MyDoor.bClosed)
			{
				TellNextPersonToGo();
			}
		}
		// End:0x6A
		if(__NFUN_130__(__NFUN_154__(PeopleWaiting.Length, 0), __NFUN_114__(CurrentUser, none)))
		{
			bStasis = true;
		}
	}
	return;
}
