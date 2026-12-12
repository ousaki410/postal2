Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0xF6
	if(__NFUN_132__(__NFUN_151__(Damage, 0), Level.Game.bIsSingleplayer))
	{
		super.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		// End:0xF6
		if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Pawn.Weapon, P2Pawn(Pawn).MyUrethra), Pawn.Weapon.IsFiring()), DamageStopsPiss(DamageType)))
		{
			P2Weapon(Pawn.Weapon).ForceEndFire();
			P2Weapon(Pawn.Weapon).UseWaitTime = __NFUN_174__(SayTime, __NFUN_195__());
			Pawn.Weapon.__NFUN_113__('WaitAfterStopping');
		}
	}
	return;
}
