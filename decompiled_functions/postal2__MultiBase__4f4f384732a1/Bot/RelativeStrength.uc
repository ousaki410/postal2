Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.RelativeStrength'
function RelativeStrength()
{
	local @NULL Other;

	// End:0x44
	if(__NFUN_114__(Pawn, none))
	{
		__NFUN_232__(__NFUN_112__("Relative strength with no pawn in state ", string(__NFUN_284__())));
		return 0.0000000;
	}
	adjustedOther = int(__NFUN_171__(0.5000000, float(__NFUN_146__(Other.Health, Other.default.Health))));
	Compare = __NFUN_171__(0.0100000, float(__NFUN_147__(adjustedOther, Pawn.Health)));
	// End:0x151
	if(__NFUN_119__(Pawn.Weapon, none))
	{
		__NFUN_185__(Compare, __NFUN_171__(Pawn.DamageScaling, __NFUN_175__(Pawn.Weapon.RateSelf(), 0.3000000)));
		// End:0x151
		if(__NFUN_176__(Pawn.Weapon.AIRating, 0.5000000))
		{
			__NFUN_184__(Compare, 0.3000000);
			// End:0x151
			if(__NFUN_130__(__NFUN_119__(Other.Weapon, none), __NFUN_177__(Other.Weapon.AIRating, 0.5000000)))
			{
				__NFUN_184__(Compare, 0.3500000);
			}
		}
	}
	// End:0x19B
	if(__NFUN_119__(Other.Weapon, none))
	{
		__NFUN_184__(Compare, __NFUN_171__(Other.DamageScaling, __NFUN_175__(Other.Weapon.GetRating(), 0.3000000)));
	}
	// End:0x1DE
	if(__NFUN_177__(Other.Location.Z, __NFUN_174__(Pawn.Location.Z, float(400))))
	{
		__NFUN_185__(Compare, 0.2000000);		
	}
	else
	{
		// End:0x21E
		if(__NFUN_177__(Pawn.Location.Z, __NFUN_174__(Other.Location.Z, float(400))))
		{
			__NFUN_184__(Compare, 0.1500000);
		}
	}
	return Compare;
	return;
}
