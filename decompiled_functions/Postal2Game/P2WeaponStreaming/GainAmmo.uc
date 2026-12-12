Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponStreaming.GainAmmo'
function GainAmmo()
{
	local float DeltaTime;

	__NFUN_184__(AmmoRemainder, __NFUN_171__(AmmoGainRate, DeltaTime));
	// End:0x42
	if(__NFUN_177__(AmmoRemainder, float(1)))
	{
		AmmoType.AddAmmo(1);
		AmmoRemainder = __NFUN_175__(AmmoRemainder, float(1));
		return true;
	}
	return false;
	return;
}
