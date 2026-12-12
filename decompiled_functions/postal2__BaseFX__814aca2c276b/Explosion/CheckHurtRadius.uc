Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Explosion.CheckHurtRadius'
final simulated function CheckHurtRadius()
{
	local float DamageAmount;

	__NFUN_161__(Kills, HurtRadiusEX(DamageAmount, DamageRadius, DamageType, MomMag, HitLocation,,, true,,,, true, "Kumquat,Fanatic", bSuicideTaliban));
	// End:0xC4
	if(__NFUN_130__(__NFUN_153__(Kills, 5), __NFUN_132__(self.__NFUN_303__('GrenadeHeadExplosion'), self.__NFUN_303__('MiniNukeHeadExplosion'))))
	{
		// End:0x87
		foreach __NFUN_313__(Class'Engine.PlayerController', PlayerLocal)
		{
			// End:0x87
			break;			
		}		
		// End:0xC4
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerLocal.GetEntryLevel().EvaluateAchievement(PlayerLocal, 'SuicideBomber');
		}
	}
	// End:0x144
	if(__NFUN_130__(__NFUN_154__(bSuicideTaliban, 1), __NFUN_132__(self.__NFUN_303__('GrenadeHeadExplosion'), self.__NFUN_303__('MiniNukeHeadExplosion'))))
	{
		// End:0x107
		foreach __NFUN_313__(Class'Engine.PlayerController', PlayerLocal)
		{
			// End:0x107
			break;			
		}		
		// End:0x144
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerLocal.GetEntryLevel().EvaluateAchievement(PlayerLocal, 'ReversePsychology');
		}
	}
	return;
}
