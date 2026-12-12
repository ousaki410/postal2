Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.PlaySelect'
simulated function PlaySelect()
{
	local bool bPlaySelect;

	bForceFire = false;
	bForceAltFire = false;
	// End:0x3F
	if(__NFUN_132__(__NFUN_129__(__NFUN_282__()), __NFUN_129__(AnimIsInGroup(0, GetPlaySelectAnim()))))
	{
		__NFUN_259__(GetPlaySelectAnim(), WeaponSpeedLoad, 0.0000000);
	}
	// End:0xBA
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(P2Player(Instigator.Controller), none), __NFUN_129__(P2Pawn(Instigator).bPlayerStarting)), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, P2Pawn(Instigator).SpawnTime), 1.0000000)))
	{
		Instigator.__NFUN_264__(SelectSound, 1, 1.0000000);
	}
	return;
}
