Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DashAttackUpdate'
function DashAttackUpdate()
{
	local int i;

	PlayAnimInfo(DashAttackLoopAnims[DashAttackAnim], DashAttackBlendTime);
	// End:0x3B
	if(__NFUN_129__(IsLocationInFacingAngle(PostalDude.Location, 180.0000000)))
	{
		__NFUN_113__('DashAttackEnd');
	}
	// End:0x57
	if(__NFUN_129__(IsLocationInFacingAngle(DashDest, 180.0000000)))
	{
		__NFUN_113__('DashAttackEnd');
	}
	i = 0;
	J0x5E:

	// End:0xF3 [Loop If]
	if(__NFUN_150__(i, DashCollisionChecks.Length))
	{
		StartTrace = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, DashCollisionChecks[i]));
		EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Pawn.Rotation), DashCollisionCheckDist));
		// End:0xE9
		if(__NFUN_129__(__NFUN_548__(EndTrace, StartTrace)))
		{
			__NFUN_113__('DashAttackEnd');
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5E;
	}
	return;
}
