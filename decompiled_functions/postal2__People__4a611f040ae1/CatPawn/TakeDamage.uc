Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	lambc = LambController(Controller);
	// End:0x32
	if(Controller.bStasis)
	{
		lambc.ComeOutOfStasis(false);
	}
	// End:0x3F
	if(__NFUN_152__(Damage, 0))
	{
		return;
	}
	// End:0x17C
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'), __NFUN_258__(DamageType, Class'BaseFX.ScytheDamage')))
	{
		// End:0xC6
		if(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())), bNoDismemberment))
		{
			super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);			
		}
		else
		{
			// End:0x162
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(instigatedBy.Controller, none)), instigatedBy.Controller.bIsPlayer))
			{
				P2GameInfoSingle(Level.Game).TheGameState.PawnKilledByDude(self, DamageType);
			}
			SplitInHalf(instigatedBy, HitLocation, DamageType);
		}
		return;		
	}
	else
	{
		super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
