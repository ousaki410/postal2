Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.Returning.AdjustSeek'
function AdjustSeek()
{
	local @NULL toThrower;

	toThrower = __NFUN_226__(__NFUN_216__(__NFUN_215__(Instigator.Location, __NFUN_214__(Instigator.EyePosition(), float(2))), Location));
	vmag = __NFUN_225__(Velocity);
	Acceleration = __NFUN_213__(ReturnMag, toThrower);
	Velocity = __NFUN_215__(__NFUN_214__(Velocity, float(2)), __NFUN_214__(__NFUN_213__(vmag, toThrower), float(2)));
	return;
}
