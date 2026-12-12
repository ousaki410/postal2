Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponStreaming.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x29
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ForceFinish();
		return;
	}
	ServerFire();
	// End:0x4C
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		PrepStreaming();
		__NFUN_113__('StartStream');
	}
	return;
}
