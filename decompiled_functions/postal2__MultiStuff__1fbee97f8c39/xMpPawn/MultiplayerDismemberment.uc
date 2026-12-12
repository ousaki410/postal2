Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.MultiplayerDismemberment'
simulated function MultiplayerDismemberment()
{
	local Class DamageType;

	bNoDismemberment = false;
	// End:0x3B
	if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
	{
		HandleSever(none, Momentum, DamageType, -2, Damage, HitLocation);		
	}
	else
	{
		// End:0x69
		if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
		{
			HandleSledge(none, Momentum, DamageType, Damage, HitLocation);			
		}
		else
		{
			// End:0x94
			if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
			{
				HandleScythe(none, Momentum, DamageType, Damage, HitLocation);
			}
		}
	}
	return;
}
