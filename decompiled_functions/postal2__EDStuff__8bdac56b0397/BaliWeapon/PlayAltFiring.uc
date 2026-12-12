Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BaliWeapon.PlayAltFiring'
simulated function PlayAltFiring()
{
	super(P2Weapon).PlayAltFiring();
	// End:0x17
	if(__NFUN_129__(bShowHint1))
	{
		TurnOffHint();
	}
	switch(__NFUN_167__(2))
	{
		// End:0x41
		case 0:
			__NFUN_259__('Shoot1', __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0x68
			break;
		// End:0x65
		case 1:
			__NFUN_259__('Shoot1Left', __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0x68
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
