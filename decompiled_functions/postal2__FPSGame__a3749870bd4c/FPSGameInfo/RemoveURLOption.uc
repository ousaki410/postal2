Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.RemoveURLOption'
function RemoveURLOption()
{
	local string URL;

	Start = __NFUN_126__(__NFUN_235__(URL), __NFUN_112__("?", __NFUN_235__(Name)));
	// End:0xEB
	if(__NFUN_153__(Start, 0))
	{
		tmp = __NFUN_234__(URL, __NFUN_147__(__NFUN_147__(__NFUN_125__(URL), Start), 1));
		end1 = __NFUN_126__(tmp, "?");
		end2 = __NFUN_126__(tmp, "#");
		// End:0x91
		if(__NFUN_130__(__NFUN_150__(end1, 0), __NFUN_150__(end2, 0)))
		{
			URL = __NFUN_128__(URL, Start);			
		}
		else
		{
			// End:0xB8
			if(__NFUN_130__(__NFUN_150__(end2, end1), __NFUN_153__(end2, 0)))
			{
				end1 = end2;
			}
			URL = __NFUN_112__(__NFUN_128__(URL, Start), __NFUN_234__(URL, __NFUN_147__(__NFUN_147__(__NFUN_147__(__NFUN_125__(URL), Start), end1), 1)));
		}
	}
	return URL;
	return;
}
