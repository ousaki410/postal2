Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeeder.VaryStream'
function VaryStream()
{
	local float DeltaTime;

	vdirsize = __NFUN_225__(VaryDir);
	// End:0xAA
	if(__NFUN_177__(vdirsize, 0.0002000))
	{
		__NFUN_185__(VaryTime, DeltaTime);
		VaryDir = __NFUN_214__(__NFUN_213__(VaryTime, __NFUN_215__(VaryDirMaxUse, VaryDirMaxUse)), 0.2000000);
		// End:0xA7
		if(__NFUN_178__(VaryTime, float(0)))
		{
			VaryTime = 0.2000000;
			// End:0x95
			if(VaryUp)
			{
				VaryDirMaxUse = __NFUN_213__(-1.2000000, VaryDirMaxUse);
				// End:0x92
				if(__NFUN_177__(vdirsize, 0.0100000))
				{
					VaryUp = false;
				}				
			}
			else
			{
				VaryDirMaxUse = __NFUN_213__(-0.8000000, VaryDirMaxUse);
			}
		}		
	}
	else
	{
		VaryDirMaxUse.X = __NFUN_175__(__NFUN_171__(0.2000000, __NFUN_195__()), 0.1000000);
		VaryDirMaxUse.Y = __NFUN_175__(__NFUN_171__(0.2000000, __NFUN_195__()), 0.1000000);
		VaryDirMaxUse.Z = __NFUN_175__(__NFUN_171__(0.2000000, __NFUN_195__()), 0.1000000);
		__NFUN_222__(VaryDirMaxUse, float(10));
		VaryDir = VaryDirMaxUse;
		VaryUp = true;
	}
	return;
}
