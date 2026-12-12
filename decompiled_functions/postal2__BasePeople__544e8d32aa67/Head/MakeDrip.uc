Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.MakeDrip'
function MakeDrip()
{
	local Class UseClass;

	// End:0x84
	if(__NFUN_119__(HeadDrips, none))
	{
		// End:0x3F
		if(__NFUN_132__(__NFUN_180__(HeadDrips.LifeSpan, float(0)), HeadDrips.bDeleteMe))
		{
			HeadDrips = none;			
		}
		else
		{
			// End:0x84
			if(__NFUN_119__(HeadDrips.Class, UseClass))
			{
				HeadDrips.LifeSpan = 1.0000000;
				HeadDrips.__NFUN_280__(0.0000000, false);
				HeadDrips = none;
			}
		}
	}
	// End:0xB5
	if(__NFUN_114__(HeadDrips, none))
	{
		HeadDrips = __NFUN_278__(UseClass, self,, Location);
		HeadDrips.__NFUN_298__(Owner);
	}
	return;
}
