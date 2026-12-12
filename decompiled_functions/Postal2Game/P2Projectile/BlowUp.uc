Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Projectile.BlowUp'
simulated function BlowUp()
{
	local @NULL HitLocation;

	// End:0x3B
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		HurtRadius(Damage, DamageRadius, MyDamageType, MomentumTransfer, HitLocation);		
	}
	else
	{
		HurtRadius(DamageMP, DamageRadius, MyDamageType, MomentumTransfer, HitLocation);
	}
	// End:0x72
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		__NFUN_512__(1.0000000);
	}
	return;
}
