Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.AdjustAimError'
function AdjustAimError()
{
	local float aimerror;

	aimerror = __NFUN_171__(aimerror, __NFUN_175__(float(11), __NFUN_171__(float(10), __NFUN_219__(__NFUN_214__(__NFUN_216__(Target.Location, Pawn.Location), TargetDist), __NFUN_226__(__NFUN_216__(__NFUN_215__(Target.Location, __NFUN_213__(1.2500000, Target.Velocity)), __NFUN_215__(Pawn.Location, Pawn.Velocity)))))));
	// End:0x9C
	if(bDefendMelee)
	{
		__NFUN_182__(aimerror, 0.5000000);
	}
	// End:0xBF
	if(bInstantProj)
	{
		__NFUN_182__(aimerror, __NFUN_174__(0.5000000, __NFUN_171__(0.0900000, Skill)));
	}
	// End:0xE8
	if(__NFUN_129__(bDefendMelee))
	{
		__NFUN_182__(aimerror, __NFUN_175__(3.3000000, __NFUN_171__(0.4000000, __NFUN_174__(Skill, __NFUN_195__()))));
	}
	// End:0x162
	if(__NFUN_130__(__NFUN_176__(Skill, float(6)), __NFUN_132__(__NFUN_132__(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, Pawn.LastPainTime), 0.2000000), __NFUN_154__(int(Pawn.Physics), int(2))), __NFUN_154__(int(Target.Physics), int(2)))))
	{
		__NFUN_182__(aimerror, 1.2000000);
	}
	// End:0x1AC
	if(__NFUN_177__(AcquireTime, __NFUN_174__(__NFUN_175__(Level.TimeSeconds, float(6)), Skill)))
	{
		AcquireTime = __NFUN_175__(Level.TimeSeconds, float(6));
		__NFUN_182__(aimerror, float(2));
	}
	// End:0x1D9
	if(__NFUN_132__(__NFUN_129__(bLeadTargetNow), __NFUN_176__(Accuracy, float(0))))
	{
		__NFUN_185__(aimerror, __NFUN_171__(aimerror, Accuracy));
	}
	return __NFUN_175__(float(__NFUN_167__(int(__NFUN_171__(float(2), aimerror)))), aimerror);
	return;
}
