Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserGSpyLink.GotMatch'
function GotMatch()
{
	local int MatchData;

	switch(MatchData)
	{
		// End:0x24
		case 1:
			__NFUN_117__('Tick');
			WaitForCount(6, 5.0000000, 2);
			// End:0x10C
			break;
		// End:0x91
		case 2:
			__NFUN_117__('Tick');
			SendBufferedData(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("\\gamename\\", GameSpyGameName()), "\\location\\"), string(ServerRegion)), "\\validate\\"), GameSpyValidate(WaitResult)), "\\final\\"));
			__NFUN_113__('FoundSecretState');
			// End:0x10C
			break;
		// End:0xDC
		case 3:
			__NFUN_117__('Tick');
			// End:0xC9
			if(__NFUN_122__(WaitResult, "final\\"))
			{
				OwnerFactory.QueryFinished(true);
				__NFUN_113__('Done');				
			}
			else
			{
				WaitFor("\\", 10.0000000, 4);
			}
			// End:0x10C
			break;
		// End:0x106
		case 4:
			__NFUN_117__('Tick');
			HandleServer(WaitResult);
			WaitFor("\\", 5.0000000, 3);
			// End:0x10C
			break;
		// End:0xFFFF
		default:
			// End:0x10C
			break;
			break;
	}
	return;
}
