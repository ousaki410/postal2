Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.IsErrandCompleted'
function IsErrandCompleted()
{
	local string UniqueName;

	// End:0x3A
	if(FindErrand(UniqueName, Day, Errand))
	{
		// End:0x37
		if(Days[Day].IsErrandComplete(Errand))
		{
			return true;
		}		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("P2GameInfoSingle.IsErrandCompleted(): Couldn't find errand with UniqueName=", UniqueName));
	}
	return false;
	return;
}
