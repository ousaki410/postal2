Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.CylinderBuilder.Build'
function Build()
{
	local bool ReturnValue;

	// End:0x13
	if(__NFUN_150__(Sides, 3))
	{
		return BadParameters();
	}
	// End:0x36
	if(__NFUN_132__(__NFUN_178__(Height, float(0)), __NFUN_178__(OuterRadius, float(0))))
	{
		return BadParameters();
	}
	// End:0x66
	if(__NFUN_130__(Hollow, __NFUN_132__(__NFUN_178__(InnerRadius, float(0)), __NFUN_179__(InnerRadius, OuterRadius))))
	{
		return BadParameters();
	}
	BeginBrush(false, GroupName);
	BuildCylinder(1, AlignToSide, Sides, Height, OuterRadius);
	// End:0x19F
	if(Hollow)
	{
		BuildCylinder(-1, AlignToSide, Sides, Height, InnerRadius);
		j = -1;
		J0xC2:

		// End:0x19C [Loop If]
		if(__NFUN_150__(j, 2))
		{
			i = 0;
			J0xD5:

			// End:0x190 [Loop If]
			if(__NFUN_150__(i, Sides))
			{
				Poly4i(j, __NFUN_146__(__NFUN_144__(i, 2), __NFUN_145__(__NFUN_147__(1, j), 2)), __NFUN_146__(__NFUN_144__(int(__NFUN_173__(float(__NFUN_146__(i, 1)), float(Sides))), 2), __NFUN_145__(__NFUN_147__(1, j), 2)), __NFUN_146__(__NFUN_146__(__NFUN_144__(int(__NFUN_173__(float(__NFUN_146__(i, 1)), float(Sides))), 2), __NFUN_145__(__NFUN_147__(1, j), 2)), __NFUN_144__(Sides, 2)), __NFUN_146__(__NFUN_146__(__NFUN_144__(i, 2), __NFUN_145__(__NFUN_147__(1, j), 2)), __NFUN_144__(Sides, 2)), 'Cap');
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xD5;
			}
			__NFUN_161__(j, 2);
			// [Loop Continue]
			goto J0xC2;
		}		
	}
	else
	{
		j = -1;
		J0x1AA:

		// End:0x215 [Loop If]
		if(__NFUN_150__(j, 2))
		{
			PolyBegin(j, 'Cap');
			i = 0;
			J0x1CD:

			// End:0x203 [Loop If]
			if(__NFUN_150__(i, Sides))
			{
				Polyi(__NFUN_146__(__NFUN_144__(i, 2), __NFUN_145__(__NFUN_147__(1, j), 2)));
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x1CD;
			}
			PolyEnd();
			__NFUN_161__(j, 2);
			// [Loop Continue]
			goto J0x1AA;
		}
	}
	return EndBrush();
	return;
}
