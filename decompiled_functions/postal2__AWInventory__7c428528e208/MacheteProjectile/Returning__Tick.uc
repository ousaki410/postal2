Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.Returning.Tick'
function Tick()
{
	local float DeltaTime;

	toThrower = __NFUN_216__(__NFUN_215__(Instigator.Location, __NFUN_214__(Instigator.EyePosition(), float(2))), Location);
	// End:0x53
	if(__NFUN_176__(__NFUN_225__(toThrower), __NFUN_171__(1.5000000, CollisionRadius)))
	{
		TouchThrower();		
	}
	else
	{
		toThrower = __NFUN_226__(toThrower);
		__NFUN_184__(FlyingTime, DeltaTime);
		// End:0xD4
		if(__NFUN_177__(FlyingTime, SeekThrowerTime))
		{
			vmag = __NFUN_225__(Velocity);
			Acceleration = __NFUN_213__(ReturnMag, toThrower);
			Velocity = __NFUN_215__(__NFUN_213__(__NFUN_175__(1.0000000, ReturnRatio), Velocity), __NFUN_213__(__NFUN_171__(ReturnRatio, vmag), toThrower));
			__NFUN_185__(FlyingTime, SeekThrowerTime);
		}
	}
	return;
}
