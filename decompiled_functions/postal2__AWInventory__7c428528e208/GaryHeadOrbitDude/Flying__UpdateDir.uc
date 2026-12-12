Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadOrbitDude.Flying.UpdateDir'
function UpdateDir()
{
	local @NULL seekdir;

	// End:0x119
	if(__NFUN_130__(__NFUN_119__(SeekTarget, none), __NFUN_129__(SeekTarget.bDeleteMe)))
	{
		VelDir = __NFUN_226__(Velocity);
		seekdir = __NFUN_226__(__NFUN_216__(SeekTarget.Location, Location));
		Velocity = __NFUN_215__(__NFUN_296__(__NFUN_212__(__NFUN_216__(vect(1.0000000, 1.0000000, 1.0000000), SeekAdjust), velmag), VelDir), __NFUN_296__(__NFUN_212__(SeekAdjust, velmag), seekdir));
		Acceleration = __NFUN_296__(__NFUN_212__(SeekAdjust, AccSeekMag), seekdir);
		// End:0xD7
		if(__NFUN_176__(__NFUN_195__(), SeekRandFreq))
		{
			userand = __NFUN_171__(SeekRandMag, __NFUN_175__(__NFUN_195__(), 0.5000000));
			__NFUN_184__(Acceleration.Z, userand);
		}
		// End:0x116
		if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Location, SeekTarget.Location)), float(1000)))
		{
			newloc = SeekTarget.Location;
			__NFUN_267__(newloc);
		}		
	}
	else
	{
		GenExplosion(Location, vect(0.0000000, 0.0000000, 1.0000000), none);
	}
	return;
}
