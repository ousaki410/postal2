Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x48
	if(__NFUN_150__(Damage, 0))
	{
		__NFUN_184__(DamageAbsorbed, __NFUN_186__(float(Damage)));
		// End:0x45
		if(__NFUN_179__(DamageAbsorbed, AbsorbedDamageBeforeTaunt))
		{
			DamageAbsorbed = 0.0000000;
			MyPawn.PlayDialogCantHurt(true);
		}		
	}
	else
	{
		__NFUN_184__(DamageTaken, float(Damage));
		// End:0x80
		if(__NFUN_179__(DamageTaken, TakenDamageBeforeOuch))
		{
			DamageTaken = 0.0000000;
			MyPawn.PlayDialogHurt(true);
		}
	}
	super(Controller).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	return;
}
