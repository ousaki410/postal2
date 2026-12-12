Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x1F
	if(__NFUN_178__(MyPawn.NonLethalHealth, float(0)))
	{
		DoGetKnockedOut();		
	}
	else
	{
		// End:0x3D
		if(__NFUN_258__(DamageType, Class'BaseFX.DervishDamage'))
		{
			DervishAttack(instigatedBy);			
		}
		else
		{
			// End:0x77
			if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'), __NFUN_258__(DamageType, Class'BaseFX.MacheteDamage')))
			{
				LimbChoppedOff(FPSPawn(instigatedBy), HitLocation);				
			}
			else
			{
				super.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
			}
		}
	}
	return;
}
