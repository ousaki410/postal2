Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTSettingsCWindow.LoadCurrentValues'
function LoadCurrentValues()
{
	local int S;

	// End:0x36
	if(bFragEditEnabled)
	{
		FragEdit.SetValue(string(Class<DeathMatch>(BotmatchParent.GameClass).default.GoalScore));
	}
	TimeEdit.SetValue(string(Class<DeathMatch>(BotmatchParent.GameClass).default.TimeLimit));
	// End:0x9B
	if(__NFUN_119__(ReadyCheck, none))
	{
		ReadyCheck.bChecked = Class<DeathMatch>(BotmatchParent.GameClass).default.bPlayersMustBeReady;
	}
	// End:0xD3
	if(__NFUN_119__(ForceRespawnCheck, none))
	{
		ForceRespawnCheck.bChecked = Class<DeathMatch>(BotmatchParent.GameClass).default.bForceRespawn;
	}
	return;
}
