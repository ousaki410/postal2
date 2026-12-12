Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.MakeDrip'
function MakeDrip()
{
	local Class UseClass;

	// End:0x84
	if(__NFUN_119__(LimbDrips, none))
	{
		// End:0x3F
		if(__NFUN_132__(__NFUN_180__(LimbDrips.LifeSpan, float(0)), LimbDrips.bDeleteMe))
		{
			LimbDrips = none;			
		}
		else
		{
			// End:0x84
			if(__NFUN_119__(LimbDrips.Class, UseClass))
			{
				LimbDrips.LifeSpan = 1.0000000;
				LimbDrips.__NFUN_280__(0.0000000, false);
				LimbDrips = none;
			}
		}
	}
	// End:0xB5
	if(__NFUN_114__(LimbDrips, none))
	{
		LimbDrips = __NFUN_278__(UseClass, self,, Location);
		LimbDrips.__NFUN_298__(Owner);
	}
	return;
}
