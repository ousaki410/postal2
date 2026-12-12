Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleExplosionDead'
function HandleExplosionDead()
{
	local int Damage;

	// End:0x69
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), __NFUN_129__(P2GameInfo(Level.Game).bEnableExplosionDismemberment)), bNoDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())))
	{
		return;
	}
	userand = __NFUN_167__(6);
	switch(userand)
	{
		// End:0xA2
		case 0:
			HandleSever(instigatedBy, Momentum, DamageType, 2, Damage, HitLocation);
			// End:0x15D
			break;
		// End:0xC9
		case 1:
			HandleSever(instigatedBy, Momentum, DamageType, 0, Damage, HitLocation);
			// End:0x15D
			break;
		// End:0xF2
		case 2:
			HandleSever(instigatedBy, Momentum, DamageType, 6, Damage, HitLocation);
			// End:0x15D
			break;
		// End:0x11B
		case 3:
			HandleSever(instigatedBy, Momentum, DamageType, 4, Damage, HitLocation);
			// End:0x15D
			break;
		// End:0x15A
		case 4:
			// End:0x157
			if(__NFUN_130__(__NFUN_129__(bMissingTopHalf), __NFUN_129__(bMissingBottomHalf)))
			{
				ChopInHalf(instigatedBy, DamageType, Momentum, Damage, HitLocation);
			}
			// End:0x15D
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
