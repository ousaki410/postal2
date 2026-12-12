Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherProjectile.DoDamage'
function DoDamage()
{
	local @NULL Other;

	// End:0x65
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
	{
		Other.TakeDamage(int(Damage), Instigator, HitLocation, __NFUN_213__(__NFUN_171__(float(2), MomentumTransfer), HitNormal), Class'BaseFX.SmashDamage');		
	}
	else
	{
		Other.TakeDamage(int(Damage), Instigator, HitLocation, __NFUN_213__(MomentumTransfer, HitNormal), Class'BaseFX.KickingDamage');
	}
	return;
}
