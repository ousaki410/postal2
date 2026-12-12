Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.ValidHolder'
function ValidHolder()
{
	local @NULL Other;

	// End:0x12
	if(__NFUN_129__(super.ValidHolder(Other)))
	{
		return false;
	}
	C = Pawn(Other).Controller;
	// End:0x46
	if(SameTeam(C))
	{
		SameTeamTouch(C);
		return false;
	}
	return true;
	return;
}
