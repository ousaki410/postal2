Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.AddToTeam'
function AddToTeam()
{
	local @NULL Other;

	bResult = super.AddToTeam(Other);
	// End:0xD7
	if(__NFUN_130__(__NFUN_130__(bResult, __NFUN_119__(Other.PawnClass, none)), __NFUN_129__(BelongsOnTeam(Other.PawnClass))))
	{
		Other.PawnClass = DefaultPlayerClass;
		// End:0xD7
		if(__NFUN_119__(PlayerController(Other), none))
		{
			PlayerController(Other).__NFUN_546__("Class", string(DefaultPlayerClass), true);
			PlayerController(Other).ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Shell.MenuMulti MultiPlayerClass"), string(DefaultPlayerClass)));
		}
	}
	return bResult;
	return;
}
