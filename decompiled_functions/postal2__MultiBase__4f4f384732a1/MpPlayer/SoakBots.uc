Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.SoakBots'
exec function SoakBots()
{
	local @NULL B;

	__NFUN_231__("Start Soaking");
	MPGameInfo(Level.Game).bSoaking = true;
	// End:0x52
	foreach __NFUN_313__(Class'MultiBase.Bot', B)
	{
		B.bSoaking = true;		
	}	
	return;
}
