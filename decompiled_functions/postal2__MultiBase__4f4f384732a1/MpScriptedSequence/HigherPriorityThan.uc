Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpScriptedSequence.HigherPriorityThan'
function HigherPriorityThan()
{
	local @NULL S;

	NumChecked = 1.0000000;
	// End:0x1E
	if(bAvoid)
	{
		bAvoid = false;
		return false;
	}
	// End:0x5A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CurrentUser, none), __NFUN_129__(CurrentUser.bDeleteMe)), CurrentUser.SameTeamAs(B)))
	{
		return false;
	}
	// End:0x85
	if(__NFUN_132__(__NFUN_114__(S, none), __NFUN_150__(int(S.Priority), int(Priority))))
	{
		return true;
	}
	// End:0xA3
	if(__NFUN_151__(int(S.Priority), int(Priority)))
	{
		return false;
	}
	// End:0xD3
	if(__NFUN_130__(__NFUN_119__(B.FavoriteWeapon, none), __NFUN_114__(B.FavoriteWeapon, WeaponPreference)))
	{
		return true;
	}
	__NFUN_184__(S.NumChecked, float(1));
	return __NFUN_176__(__NFUN_195__(), __NFUN_172__(float(1), S.NumChecked));
	return;
}
