Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerList.PingDone'
function PingDone()
{
	local bool bInitial;

	// End:0x17
	if(__NFUN_119__(ServerPing, none))
	{
		ServerPing.__NFUN_279__();
	}
	ServerPing = none;
	bPinging = false;
	bPingFailed = __NFUN_129__(bSuccess);
	bPinged = true;
	OldSentinel = UBrowserServerList(Sentinel);
	// End:0xEB
	if(__NFUN_129__(bNoSort))
	{
		Remove();
		// End:0xE8
		if(__NFUN_132__(__NFUN_129__(bPingFailed), __NFUN_130__(__NFUN_130__(__NFUN_119__(OldSentinel, none), __NFUN_119__(OldSentinel.Owner, none)), OldSentinel.Owner.bShowFailedServers)))
		{
			// End:0xE8
			if(__NFUN_119__(OldSentinel.Owner.PingedList, none))
			{
				OldSentinel.Owner.PingedList.AppendItem(self);
			}
		}		
	}
	else
	{
		// End:0x163
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(OldSentinel, none), __NFUN_119__(OldSentinel.Owner, none)), __NFUN_119__(OldSentinel, OldSentinel.Owner.PingedList)))
		{
			__NFUN_231__("Unsorted PingDone lost as it's not in ping list!");
		}
	}
	// End:0x193
	if(__NFUN_119__(Sentinel, none))
	{
		UBrowserServerList(Sentinel).bNeedUpdateCount = true;
		// End:0x193
		if(bInitial)
		{
			ConsiderForSubsets();
		}
	}
	// End:0x214
	if(__NFUN_129__(bJustThisServer))
	{
		// End:0x214
		if(__NFUN_119__(OldSentinel, none))
		{
			W = OldSentinel.Owner;
			// End:0x1F9
			if(W.bPingSuspend)
			{
				W.bPingResume = true;
				W.bPingResumeIntial = bInitial;				
			}
			else
			{
				OldSentinel.PingNext(bInitial, bNoSort);
			}
		}
	}
	return;
}
