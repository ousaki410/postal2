Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.Touch'
event Touch()
{
	local @NULL Other;

	// End:0xD5
	if(__NFUN_132__(__NFUN_114__(Other.Class, Spit_Rock_Class), __NFUN_114__(Other.Class, Spit_Car_Class)))
	{
		// End:0x85
		if(__NFUN_130__(__NFUN_119__(MyPawn.GreatEye, none), __NFUN_129__(MyPawn.GreatEye.bDeleteMe)))
		{
			MyPawn.GreatEye.ZapActor(Other);			
		}
		else
		{
			__NFUN_278__(Class'FX.GrenadeExplosion',,, Other.Location);
			Other.__NFUN_279__();
			LogAndGoto('SpitAttackBackfire',, "PerformInhaleAttack GotSmacked");
		}
	}
	return;
}
