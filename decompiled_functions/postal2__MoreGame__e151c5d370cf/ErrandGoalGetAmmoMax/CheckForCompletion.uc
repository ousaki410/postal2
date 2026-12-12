Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalGetAmmoMax.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	weapcheck = Weapon(Other);
	// End:0x8F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(weapcheck, none), __NFUN_255__(InvClassName, 'None')), weapcheck.__NFUN_303__(InvClassName)), __NFUN_119__(weapcheck.AmmoType, none)), __NFUN_154__(weapcheck.AmmoType.AmmoAmount, weapcheck.AmmoType.MaxAmmo)))
	{
		return true;
	}
	return false;
	return;
}
