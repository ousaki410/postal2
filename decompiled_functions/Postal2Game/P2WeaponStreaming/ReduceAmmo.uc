Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponStreaming.ReduceAmmo'
function ReduceAmmo()
{
	local float DeltaTime;

	__NFUN_185__(AmmoRemainder, __NFUN_171__(AmmoUseRate, DeltaTime));
	// End:0x5C
	if(__NFUN_130__(__NFUN_176__(AmmoRemainder, float(0)), __NFUN_151__(AmmoType.AmmoAmount, 0)))
	{
		P2AmmoInv(AmmoType).UseAmmoForShot();
		AmmoRemainder = __NFUN_174__(AmmoRemainder, float(1));
		return true;
	}
	return false;
	return;
}
