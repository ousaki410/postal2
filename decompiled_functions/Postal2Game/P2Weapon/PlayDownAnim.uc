Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.PlayDownAnim'
simulated function PlayDownAnim()
{
	// End:0x2E
	if(__NFUN_119__(FPSPawn(Instigator).MyBodyFire, none))
	{
		__NFUN_259__('Holster', 1000.0000000, 0.0000000);		
	}
	else
	{
		__NFUN_259__('Holster', WeaponSpeedHolster, 0.0500000);
		Instigator.__NFUN_264__(HolsterSound, 1, 1.0000000);
		P2MoCapPawn(Instigator).PlayWeaponDown();
	}
	return;
}
