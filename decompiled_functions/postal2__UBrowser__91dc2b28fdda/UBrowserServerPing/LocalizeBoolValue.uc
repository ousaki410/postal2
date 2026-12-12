Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.LocalizeBoolValue'
function LocalizeBoolValue()
{
	local string Value;

	// End:0x25
	if(__NFUN_132__(__NFUN_124__(Value, "True"), __NFUN_124__(Value, "1")))
	{
		return TrueString;
	}
	// End:0x4B
	if(__NFUN_132__(__NFUN_124__(Value, "False"), __NFUN_124__(Value, "0")))
	{
		return FalseString;
	}
	return Value;
	return;
}
