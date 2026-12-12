Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.LavaSpewProjectile.Dying.Tick'
event Tick()
{
	local float dt;

	NewDrawScale = __NFUN_175__(DrawScale, __NFUN_171__(ShrinkRate, dt));
	// End:0x2C
	if(__NFUN_178__(NewDrawScale, float(0)))
	{
		__NFUN_279__();		
	}
	else
	{
		SetDrawScale(NewDrawScale);
	}
	return;
}
