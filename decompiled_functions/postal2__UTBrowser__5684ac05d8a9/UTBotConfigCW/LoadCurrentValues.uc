Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.LoadCurrentValues'
function LoadCurrentValues()
{
	local int i;

	// End:0x38
	if(__NFUN_119__(MinPlayersEdit, none))
	{
		MinPlayersEdit.SetValue(string(Class<DeathMatch>(BotmatchParent.GameClass).default.MinPlayers));
	}
	i = 0;
	J0x3F:

	// End:0x6F [Loop If]
	if(__NFUN_150__(i, 8))
	{
		SkillCombo.AddItem(IQNames[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3F;
	}
	val = int(Class<DeathMatch>(BotmatchParent.GameClass).default.BotDifficulty);
	// End:0xB8
	if(__NFUN_151__(val, 0))
	{
		SkillCombo.SetValue(IQNames[val]);
	}
	return;
}
