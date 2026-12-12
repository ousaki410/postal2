Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Trigger.IsRelevant'
function IsRelevant()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_129__(bInitiallyActive))
	{
		return false;
	}
	// End:0x25
	if(__NFUN_130__(bTriggerOnceOnly, __NFUN_129__(bCollideActors)))
	{
		return false;
	}
	switch(TriggerType)
	{
		// End:0x58
		case 5:
			return __NFUN_130__(__NFUN_119__(Pawn(Other), none), Pawn(Other).IsHumanControlled());
		// End:0x9D
		case 0:
			return __NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_132__(Pawn(Other).IsPlayerPawn(), Pawn(Other).WasPlayerPawn()));
		// End:0xCA
		case 1:
			return __NFUN_130__(__NFUN_119__(Pawn(Other), none), Pawn(Other).CanTrigger(self));
		// End:0xE6
		case 2:
			return __NFUN_258__(Other.Class, ClassProximityType);
		// End:0xED
		case 3:
			return true;
		// End:0x11F
		case 4:
			return __NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_179__(Projectile(Other).Damage, DamageThreshold));
		// End:0xFFFF
		default:
			return;
			break;
	}
}
