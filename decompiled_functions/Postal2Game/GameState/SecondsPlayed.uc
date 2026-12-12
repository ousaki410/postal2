Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.SecondsPlayed'
function SecondsPlayed()
{
	local string ReturnValue;

	TimeElapsedActual = GetTimeElapsed();
	Hours = int(__NFUN_172__(TimeElapsedActual, float(3600)));
	Minutes = int(__NFUN_172__(__NFUN_175__(TimeElapsedActual, float(__NFUN_144__(Hours, 3600))), float(60)));
	Seconds = int(__NFUN_175__(__NFUN_175__(TimeElapsedActual, float(__NFUN_144__(Hours, 3600))), float(__NFUN_144__(Minutes, 60))));
	S = string(Seconds);
	// End:0x98
	if(__NFUN_150__(Seconds, 10))
	{
		S = __NFUN_112__("0", S);
	}
	return S;
	return;
}
