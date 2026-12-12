Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.Connect'
function Connect()
{
	local int i;

	// End:0x11
	if(__NFUN_119__(Link, none))
	{
		Disconnect();
	}
	// End:0x76
	if(__NFUN_123__(GetPlayerOwner().PlayerReplicationInfo.PlayerName, OldPlayerName))
	{
		NickName = GetPlayerOwner().PlayerReplicationInfo.PlayerName;
		OldPlayerName = NickName;
		// End:0x73
		if(__NFUN_122__(FullName, ""))
		{
			FullName = NickName;
		}
		__NFUN_536__();
	}
	// End:0xE4
	if(__NFUN_122__(UserIdent, ""))
	{
		UserIdent = "u";
		i = 0;
		J0x92:

		// End:0xBF [Loop If]
		if(__NFUN_150__(i, 7))
		{
			UserIdent = __NFUN_112__(UserIdent, __NFUN_236__(__NFUN_146__(__NFUN_167__(10), 48)));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x92;
		}
		__NFUN_231__(__NFUN_112__("Created new UserIdent: ", UserIdent));
		__NFUN_536__();
	}
	Link = GetPlayerOwner().GetEntryLevel().__NFUN_278__(Class'UBrowser.UBrowserIRCLink');
	Link.Connect(self, Server, NickName, UserIdent, FullName, DefaultChannel);
	return;
}
