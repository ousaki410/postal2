Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.ParseAmpersand'
final function ParseAmpersand()
{
	local string S;

	HotKey = 0;
	pos = 0;
	Result = "";
	Underline = "";
	J0x1F:

	// End:0x154 [Loop If]
	if(true)
	{
		temp = __NFUN_127__(S, pos);
		NewPos = __NFUN_126__(temp, "&");
		// End:0x57
		if(__NFUN_154__(NewPos, -1))
		{
			// [Explicit Break]
			goto J0x154;
		}
		__NFUN_161__(pos, NewPos);
		// End:0xBC
		if(__NFUN_122__(__NFUN_127__(temp, __NFUN_146__(NewPos, 1), 1), "&"))
		{
			Result = __NFUN_112__(__NFUN_112__(Result, __NFUN_128__(temp, NewPos)), "&");
			// End:0xB2
			if(bCalcUnderline)
			{
				Underline = __NFUN_112__(Underline, " ");
			}
			__NFUN_165__(pos);
			// [Explicit Continue]
			goto J0x14A;
		}
		// End:0xE5
		if(__NFUN_154__(int(HotKey), 0))
		{
			HotKey = byte(__NFUN_237__(__NFUN_235__(__NFUN_127__(temp, __NFUN_146__(NewPos, 1), 1))));
		}
		Result = __NFUN_112__(Result, __NFUN_128__(temp, NewPos));
		// End:0x14A
		if(bCalcUnderline)
		{
			i = 0;
			J0x10E:

			// End:0x13A [Loop If]
			if(__NFUN_150__(i, __NFUN_147__(NewPos, 1)))
			{
				Underline = __NFUN_112__(Underline, " ");
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x10E;
			}
			Underline = __NFUN_112__(Underline, "_");
		}
		J0x14A:

		__NFUN_165__(pos);
		// [Loop Continue]
		goto J0x1F;
	}
	J0x154:

	Result = __NFUN_112__(Result, temp);
	return HotKey;
	return;
}
