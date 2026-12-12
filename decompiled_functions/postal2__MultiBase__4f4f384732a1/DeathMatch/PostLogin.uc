Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.PostLogin'
event PostLogin()
{
	local @NULL NewPlayer;

	super(GameInfo).PostLogin(NewPlayer, Options);
	MpPlayer(NewPlayer).PlayStartupMessage(StartupStage);
	// End:0x50
	if(__NFUN_123__(MatchIntroClassName, ""))
	{
		MatchIntroClass = Class<MatchIntro>(DynamicLoadObject(MatchIntroClassName, Class'Core.Class'));
	}
	MpPlayer(NewPlayer).PlayerPostLogin(MatchIntroClass);
	return;
}
