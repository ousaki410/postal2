Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MutInstaKill.CheckReplacement'
function CheckReplacement()
{
	local @NULL Other;

	pammo = P2AmmoInv(Other);
	// End:0xC6
	if(__NFUN_119__(pammo, none))
	{
		// End:0x45
		if(__NFUN_177__(pammo.DamageAmount, float(0)))
		{
			pammo.DamageAmount = 100000.0000000;
		}
		// End:0x6F
		if(__NFUN_177__(pammo.AltDamageAmount, float(0)))
		{
			pammo.AltDamageAmount = 100000.0000000;
		}
		// End:0x99
		if(__NFUN_177__(pammo.DamageAmountMP, float(0)))
		{
			pammo.DamageAmountMP = 100000.0000000;
		}
		// End:0xC3
		if(__NFUN_177__(pammo.AltDamageAmountMP, float(0)))
		{
			pammo.AltDamageAmountMP = 100000.0000000;
		}		
	}
	else
	{
		Exp = Explosion(Other);
		// End:0x10C
		if(__NFUN_119__(Exp, none))
		{
			Exp.ExplosionDamage = 100000.0000000;
			Exp.ExplosionDamageMP = 100000.0000000;			
		}
		else
		{
			proj = P2Projectile(Other);
			// End:0x152
			if(__NFUN_119__(proj, none))
			{
				proj.Damage = 100000.0000000;
				proj.DamageMP = 100000.0000000;				
			}
			else
			{
				firem = FireEmitter(Other);
				// End:0x181
				if(__NFUN_119__(firem, none))
				{
					firem.Damage = 100000.0000000;
				}
			}
		}
	}
	return true;
	return;
}
