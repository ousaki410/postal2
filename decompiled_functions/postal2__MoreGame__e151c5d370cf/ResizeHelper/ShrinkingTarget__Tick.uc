Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ResizeHelper.ShrinkingTarget.Tick'
event Tick()
{
	local float Delta;

	// End:0x213
	if(__NFUN_119__(HitActor, none))
	{
		// End:0x69
		if(__NFUN_176__(PercentToShrinkTarget, float(1)))
		{
			ShrinkPercent = __NFUN_175__(1.0000000, __NFUN_171__(__NFUN_172__(__NFUN_175__(Level.TimeSeconds, ShrinkTimeStart), TimeToShrinkTarget), __NFUN_175__(1.0000000, PercentToShrinkTarget)));
			ShrinkPercent = __NFUN_246__(ShrinkPercent, PercentToShrinkTarget, 1.0000000);			
		}
		else
		{
			ShrinkPercent = __NFUN_174__(1.0000000, __NFUN_171__(__NFUN_172__(__NFUN_175__(Level.TimeSeconds, ShrinkTimeStart), TimeToShrinkTarget), __NFUN_175__(PercentToShrinkTarget, 1.0000000)));
			ShrinkPercent = __NFUN_246__(ShrinkPercent, 1.0000000, PercentToShrinkTarget);
		}
		HitActor.SetDrawScale(__NFUN_171__(StartDrawScale, ShrinkPercent));
		HitActor.__NFUN_283__(__NFUN_171__(StartCollisionRadius, ShrinkPercent), __NFUN_171__(StartCollisionHeight, ShrinkPercent));
		// End:0x213
		if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(HitActor), none), __NFUN_119__(P2MoCapPawn(HitActor).myHead, none)))
		{
			P2MoCapPawn(HitActor).myHead.SetDrawScale(__NFUN_171__(HeadStartDrawScale, ShrinkPercent));
			P2MoCapPawn(HitActor).myHead.__NFUN_283__(__NFUN_171__(HeadStartCollisionRadius, ShrinkPercent), __NFUN_171__(HeadStartCollisionHeight, ShrinkPercent));
			i = 0;
			J0x183:

			// End:0x213 [Loop If]
			if(__NFUN_150__(i, 8))
			{
				// End:0x209
				if(__NFUN_119__(P2MoCapPawn(HitActor).Boltons[i].part, none))
				{
					P2MoCapPawn(HitActor).Boltons[i].part.SetDrawScale(__NFUN_171__(P2MoCapPawn(HitActor).Boltons[i].part.default.DrawScale, ShrinkPercent));
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x183;
			}
		}
	}
	// End:0x235
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, ShrinkTimeStart), TimeToShrinkTarget))
	{
		__NFUN_279__();
	}
	return;
}
