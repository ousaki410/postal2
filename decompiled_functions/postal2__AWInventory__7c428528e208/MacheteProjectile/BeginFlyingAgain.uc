Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.BeginFlyingAgain'
function BeginFlyingAgain()
{
	ClearLastHit();
	ReturnRatio = default.ReturnRatio;
	Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	BounceCount = 0;
	FlyTimesLeft = default.FlyTimesLeft;
	__NFUN_113__('MovingOut');
	return;
}
