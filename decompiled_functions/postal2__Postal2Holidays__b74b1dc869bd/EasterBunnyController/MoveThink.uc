Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.MoveThink'
function MoveThink()
{
	local float PostalDudeDistance;

	PostalDudeDistance = __NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location));
	// End:0x5F
	if(bIsClone)
	{
		// End:0x46
		if(ShouldUseGroundAttack(PostalDudeDistance))
		{
			__NFUN_113__('GroundAttackPrep');
			return;
		}
		// End:0x5D
		if(ShouldUseDashAttack(PostalDudeDistance))
		{
			__NFUN_113__('DashAttackPrep');
			return;
		}
		return;
	}
	// End:0x7E
	if(__NFUN_176__(Level.TimeDilation, float(1)))
	{
		__NFUN_113__('GroundAttackPrep');
		return;
	}
	// End:0x90
	if(ShouldUseFinisherAttack())
	{
		__NFUN_113__('FinisherAttackPrep');
		return;
	}
	// End:0xA7
	if(ShouldUseSmokeBombTeleport(PostalDudeDistance))
	{
		__NFUN_113__('SmokeBombMove');
		return;
	}
	// End:0xB9
	if(ShouldUseCloneSummon())
	{
		__NFUN_113__('CloneSummonMove');
		return;
	}
	// End:0xD0
	if(ShouldUseGrappleAttack(PostalDudeDistance))
	{
		__NFUN_113__('GrappleAttackPrep');
		return;
	}
	// End:0xE2
	if(ShouldUseDiveKickAttack())
	{
		__NFUN_113__('DiveKickJump');
		return;
	}
	// End:0xF9
	if(ShouldUseGroundAttack(PostalDudeDistance))
	{
		__NFUN_113__('GroundAttackPrep');
		return;
	}
	// End:0x110
	if(ShouldUseDashAttack(PostalDudeDistance))
	{
		__NFUN_113__('DashAttackPrep');
		return;
	}
	return;
}
