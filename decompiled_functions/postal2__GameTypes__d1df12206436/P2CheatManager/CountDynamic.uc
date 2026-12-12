Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.CountDynamic'
exec function CountDynamic()
{
	local @NULL CheckA;

	// End:0x1B
	if(__NFUN_129__(FPSPlayer(Outer).DebugEnabled()))
	{
		return;
	}
	__NFUN_231__("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
	i = 0;
	// End:0xA9
	foreach Outer.__NFUN_313__(Class'Engine.Actor', CheckA)
	{
		__NFUN_165__(i);		
	}	
	__NFUN_231__(__NFUN_112__("CountDynamic: Total number of dynamic actors in this level: ", string(i)));
	__NFUN_231__("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
	return;
}
