Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.StripMacro'
final function StripMacro()
{
	local string S;

	OutStr = S;
	J0x0B:

	// End:0xCB [Loop If]
	if(__NFUN_151__(__NFUN_126__(OutStr, "%KEY_"), -1))
	{
		pos = __NFUN_126__(OutStr, "%KEY_");
		LeftHalf = __NFUN_128__(OutStr, pos);
		Macro = __NFUN_234__(OutStr, __NFUN_147__(__NFUN_147__(__NFUN_125__(OutStr), pos), 5));
		pos2 = __NFUN_126__(Macro, "%");
		RightHalf = __NFUN_234__(Macro, __NFUN_147__(__NFUN_147__(__NFUN_125__(Macro), pos2), 1));
		Macro = __NFUN_128__(Macro, pos2);
		OutStr = __NFUN_112__(__NFUN_112__(LeftHalf, "   "), RightHalf);
		__NFUN_165__(Count);
		// [Loop Continue]
		goto J0x0B;
	}
	return OutStr;
	return;
}
