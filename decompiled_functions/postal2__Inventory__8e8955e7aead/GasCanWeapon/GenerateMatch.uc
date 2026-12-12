Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GasCanWeapon.GenerateMatch'
function GenerateMatch()
{
	local @NULL HitLocation;

	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	thematch = __NFUN_278__(Class'FX.FireMatch', Instigator,, StartTrace, AdjustedAim);
	// End:0xBA
	if(__NFUN_119__(thematch, none))
	{
		thematch.Velocity = __NFUN_213__(float(800), __NFUN_226__(Vector(thematch.Rotation)));
	}
	return;
}
