Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.P2Damage.GetPawnDamageEffect'
static function GetPawnDamageEffect()
{
	local @NULL HitLocation;

	// End:0x3A
	if(__NFUN_151__(Class'Engine.GameInfo'.default.GoreLevel, 0))
	{
		// End:0x28
		if(__NFUN_119__(default.LowGoreDamageEffect, none))
		{
			return default.LowGoreDamageEffect;			
		}
		else
		{
			return Victim.LowGoreBlood;
		}		
	}
	else
	{
		// End:0x69
		if(bLowDetail)
		{
			// End:0x57
			if(__NFUN_119__(default.LowDetailEffect, none))
			{
				return default.LowDetailEffect;				
			}
			else
			{
				return Victim.LowDetailBlood;
			}			
		}
		else
		{
			// End:0x7D
			if(__NFUN_119__(default.PawnDamageEffect, none))
			{
				return default.PawnDamageEffect;				
			}
			else
			{
				return Victim.BloodEffect;
			}
		}
	}
	return;
}
