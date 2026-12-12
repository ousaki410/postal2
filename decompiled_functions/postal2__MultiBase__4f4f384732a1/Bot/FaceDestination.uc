Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.FaceDestination'
function FaceDestination()
{
	local float StrafingModifier;

	// End:0x28
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastSeenTime), __NFUN_175__(7.5000000, StrafingModifier)))
	{
		return true;
	}
	// End:0x35
	if(__NFUN_114__(Enemy, none))
	{
		return true;
	}
	// End:0x64
	if(__NFUN_130__(__NFUN_179__(Skill, float(6)), __NFUN_129__(Pawn.Weapon.bMeleeWeapon)))
	{
		return false;
	}
	// End:0xA0
	if(__NFUN_176__(__NFUN_225__(__NFUN_216__(MoveTarget.Location, Pawn.Location)), __NFUN_171__(2.5000000, Pawn.CollisionRadius)))
	{
		return false;
	}
	// End:0xC7
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastSeenTime), __NFUN_175__(float(4), StrafingModifier)))
	{
		return true;
	}
	RelativeDir = __NFUN_219__(__NFUN_226__(__NFUN_216__(__NFUN_216__(Enemy.Location, Pawn.Location), __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), __NFUN_175__(Enemy.Location.Z, Pawn.Location.Z)))), __NFUN_226__(__NFUN_216__(__NFUN_216__(MoveTarget.Location, Pawn.Location), __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), __NFUN_175__(MoveTarget.Location.Z, Pawn.Location.Z)))));
	// End:0x192
	if(__NFUN_177__(RelativeDir, 0.9300000))
	{
		return false;
	}
	// End:0x1BE
	if(__NFUN_130__(Pawn.Weapon.bMeleeWeapon, __NFUN_176__(RelativeDir, float(0))))
	{
		return true;
	}
	// End:0x1D9
	if(__NFUN_176__(__NFUN_195__(), __NFUN_171__(0.2000000, __NFUN_175__(float(2), StrafingModifier))))
	{
		return false;
	}
	// End:0x20F
	if(__NFUN_176__(__NFUN_174__(__NFUN_174__(__NFUN_174__(__NFUN_175__(__NFUN_171__(0.5000000, Skill), __NFUN_171__(StrafingModifier, __NFUN_195__())), RelativeDir), 0.6000000), StrafingAbility), float(0)))
	{
		return true;
	}
	return false;
	return;
}
