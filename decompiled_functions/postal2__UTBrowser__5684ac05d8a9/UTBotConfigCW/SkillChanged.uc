Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.SkillChanged'
function SkillChanged()
{
	local string diffname;

	// End:0x0D
	if(__NFUN_129__(Initialized))
	{
		return;
	}
	diffname = SkillCombo.GetValue();
	i = 0;
	J0x29:

	// End:0x5F [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0x55
		if(__NFUN_122__(diffname, IQNames[i]))
		{
			val = i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x29;
	}
	Class<DeathMatch>(BotmatchParent.GameClass).default.BotDifficulty = float(val);
	return;
}
