Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.HoursPlayed'
function HoursPlayed()
{
	local string ReturnValue;

	TimeElapsedActual = GetTimeElapsed();
	Hours = int(__NFUN_172__(TimeElapsedActual, float(3600)));
	S = string(Hours);
	// End:0x4B
	if(__NFUN_150__(Hours, 10))
	{
		S = __NFUN_112__("0", S);
	}
	return S;
	return;
}
