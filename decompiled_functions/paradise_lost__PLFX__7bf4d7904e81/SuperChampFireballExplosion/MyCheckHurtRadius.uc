Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.SuperChampFireballExplosion.MyCheckHurtRadius'
simulated function MyCheckHurtRadius()
{
	local float DamageAmount;

	// End:0x51
	if(__NFUN_130__(__NFUN_119__(Instigator.Controller, none), __NFUN_119__(LambController(Instigator.Controller), none)))
	{
		Hero = LambController(Instigator.Controller).Hero;
	}
	HurtRadiusEX(DamageAmount, DamageRadius, DamageType, MomMag, HitLocation,,, true, true, Hero,, true);
	return;
}
