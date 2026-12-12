Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.WeaponPreference'
function WeaponPreference()
{
	local @NULL W;

	// End:0x6E
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(GoalScript, none), __NFUN_119__(GoalScript.WeaponPreference, none)), __NFUN_258__(W.Class, GoalScript.WeaponPreference)), Pawn.ReachedDestination(GoalScript.GetMoveTarget())))
	{
		return 0.3000000;
	}
	// End:0x7F
	if(__NFUN_114__(FavoriteWeapon, none))
	{
		return 0.0000000;
	}
	// End:0x9E
	if(__NFUN_258__(W.Class, FavoriteWeapon))
	{
		return 0.3000000;
	}
	return;
}
