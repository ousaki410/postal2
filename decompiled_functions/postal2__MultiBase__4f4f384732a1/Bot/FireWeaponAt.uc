Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.FireWeaponAt'
function FireWeaponAt()
{
	local @NULL A;

	// End:0x16
	if(__NFUN_114__(A, none))
	{
		A = Enemy;
	}
	// End:0x34
	if(__NFUN_132__(__NFUN_114__(A, none), __NFUN_119__(Focus, A)))
	{
		return false;
	}
	Target = A;
	// End:0x90
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), Pawn.Weapon.HasAmmo()))
	{
		return WeaponFireAgain(Pawn.Weapon.RefireRate(), false);
	}
	return false;
	return;
}
