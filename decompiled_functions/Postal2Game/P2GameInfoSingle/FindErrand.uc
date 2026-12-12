Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.FindErrand'
function FindErrand()
{
	local string UniqueName;

	Day = 0;
	J0x07:

	// End:0x4E [Loop If]
	if(__NFUN_150__(Day, Days.Length))
	{
		Errand = Days[Day].FindErrand(UniqueName);
		// End:0x44
		if(__NFUN_153__(Errand, 0))
		{
			return true;
		}
		__NFUN_165__(Day);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
