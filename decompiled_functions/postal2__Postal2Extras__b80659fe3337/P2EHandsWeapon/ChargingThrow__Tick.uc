Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.ChargingThrow.Tick'
simulated event Tick()
{
	local float DeltaTime;

	global.Tick(DeltaTime);
	// End:0x51
	if(__NFUN_132__(__NFUN_130__(NotDedOnServer(), __NFUN_129__(Instigator.PressingAltFire())), __NFUN_179__(__NFUN_175__(Level.TimeSeconds, ChargeStart), 1.0000000)))
	{
		FinishShot();
	}
	return;
}
