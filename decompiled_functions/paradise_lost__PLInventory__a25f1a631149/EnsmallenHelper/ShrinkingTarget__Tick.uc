Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenHelper.ShrinkingTarget.Tick'
event Tick()
{
	local float Delta;

	// End:0x1F6
	if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_119__(MyPawn, none)))
	{
		super.Tick(Delta);
		ShrinkPercent = __NFUN_175__(1.0000000, __NFUN_171__(__NFUN_172__(__NFUN_175__(Level.TimeSeconds, ShrinkTimeStart), TimeToShrinkTarget), __NFUN_175__(1.0000000, PercentToShrinkTarget)));
		ShrinkPercent = __NFUN_246__(ShrinkPercent, PercentToShrinkTarget, 1.0000000);
		hitpawn.SetDrawScale(__NFUN_171__(StartDrawScale, ShrinkPercent));
		hitpawn.__NFUN_283__(__NFUN_171__(StartCollisionRadius, ShrinkPercent), __NFUN_171__(StartCollisionHeight, ShrinkPercent));
		// End:0x1B2
		if(__NFUN_119__(P2MoCapPawn(hitpawn), none))
		{
			P2MoCapPawn(hitpawn).myHead.SetDrawScale(__NFUN_171__(HeadStartDrawScale, ShrinkPercent));
			P2MoCapPawn(hitpawn).myHead.__NFUN_283__(__NFUN_171__(HeadStartCollisionRadius, ShrinkPercent), __NFUN_171__(HeadStartCollisionHeight, ShrinkPercent));
			i = 0;
			J0x122:

			// End:0x1B2 [Loop If]
			if(__NFUN_150__(i, 8))
			{
				// End:0x1A8
				if(__NFUN_119__(P2MoCapPawn(hitpawn).Boltons[i].part, none))
				{
					P2MoCapPawn(hitpawn).Boltons[i].part.SetDrawScale(__NFUN_171__(P2MoCapPawn(hitpawn).Boltons[i].part.default.DrawScale, ShrinkPercent));
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x122;
			}
		}
		// End:0x1F6
		if(__NFUN_178__(ShrinkPercent, PercentToShrinkTarget))
		{
			// End:0x1F3
			if(__NFUN_119__(PersonController(hitpawn.Controller), none))
			{
				hitpawn.Controller.__NFUN_113__('FleeForever');
			}
			__NFUN_279__();
		}
	}
	return;
}
