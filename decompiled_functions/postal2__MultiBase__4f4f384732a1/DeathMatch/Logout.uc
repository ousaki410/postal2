Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.Logout'
function Logout()
{
	local @NULL Exiting;

	super(GameInfo).Logout(Exiting);
	// End:0x26
	if(Exiting.__NFUN_303__('Bot'))
	{
		__NFUN_166__(NumBots);
	}
	// End:0x38
	if(__NFUN_129__(bKillBots))
	{
		__NFUN_165__(RemainingBots);
	}
	// End:0x55
	if(__NFUN_132__(__NFUN_129__(NeedPlayers()), AddBot()))
	{
		__NFUN_166__(RemainingBots);
	}
	// End:0x67
	if(__NFUN_151__(MaxLives, 0))
	{
		CheckMaxLives(none);
	}
	return;
}
