Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTSettingsCWindow.TimeChanged'
singular function TimeChanged()
{
	local int NewTime;

	NewTime = int(TimeEdit.GetValue());
	// End:0x2A
	if(__NFUN_154__(NewTime, 1))
	{
		NewTime = 2;
	}
	Class<DeathMatch>(BotmatchParent.GameClass).default.TimeLimit = NewTime;
	return;
}
