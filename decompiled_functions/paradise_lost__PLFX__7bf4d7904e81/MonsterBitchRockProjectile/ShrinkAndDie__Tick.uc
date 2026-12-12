Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchRockProjectile.ShrinkAndDie.Tick'
event Tick()
{
	local float dt;

	Alpha = __NFUN_172__(__NFUN_175__(Level.TimeSeconds, ShrinkAndDieStart), ShrinkAndDieTime);
	__NFUN_283__(__NFUN_248__(Alpha, default.CollisionRadius, 0.0000000), __NFUN_248__(Alpha, default.CollisionHeight, 0.0000000));
	SetDrawScale(__NFUN_248__(Alpha, default.DrawScale, 0.0000000));
	// End:0x70
	if(__NFUN_179__(Alpha, 1.0000000))
	{
		__NFUN_279__();
	}
	return;
}
