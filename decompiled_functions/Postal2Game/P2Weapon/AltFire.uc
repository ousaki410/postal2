Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.AltFire'
simulated function AltFire()
{
	local float Value;

	// End:0x0D
	if(__NFUN_129__(HasAmmo()))
	{
		return;
	}
	// End:0x1E
	if(__NFUN_129__(RepeatFire()))
	{
		ServerAltFire();
	}
	// End:0x4D
	if(__NFUN_130__(__NFUN_150__(int(Role), int(ROLE_Authority)), bUsesAltFire))
	{
		__NFUN_140__(ReloadCount);
		LocalAltFire();
		__NFUN_113__('ClientFiring');
	}
	return;
}
