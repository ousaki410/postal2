Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.Sprintf'
function Sprintf()
{
	local string strFormat;

	iTokenPos = __NFUN_126__(strFormat, "~");
	J0x10:

	// End:0xDE [Loop If]
	if(__NFUN_151__(iTokenPos, -1))
	{
		iTokenLen = __NFUN_125__("~");
		iArg = int(__NFUN_127__(strFormat, iTokenPos, 1));
		iTokenLen = __NFUN_146__(iTokenLen, 1);
		// End:0xAA
		if(__NFUN_130__(__NFUN_153__(iArg, 0), __NFUN_150__(iArg, astrArgs.Length)))
		{
			strFormat = __NFUN_112__(__NFUN_112__(__NFUN_128__(strFormat, iTokenPos), astrArgs[iArg]), __NFUN_234__(strFormat, __NFUN_147__(__NFUN_125__(strFormat), __NFUN_146__(iTokenPos, iTokenLen))));			
		}
		else
		{
			strFormat = __NFUN_168__("Invalid argument", string(iArg));
		}
		iTokenPos = __NFUN_126__(strFormat, "~");
		// [Loop Continue]
		goto J0x10;
	}
	return strFormat;
	return;
}
