Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.ConeBuilder.Build'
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
	// End:0x87
	if(__NFUN_130__(Hollow, __NFUN_177__(CapHeight, Height)))
	{
		return BadParameters();
	}
	// End:0xB9
	if(__NFUN_130__(Hollow, __NFUN_130__(__NFUN_180__(CapHeight, Height), __NFUN_180__(InnerRadius, OuterRadius))))
	{
		return BadParameters();
	}
	BeginBrush(false, GroupName);
	BuildCone(1, AlignToSide, Sides, Height, OuterRadius, 'Top');
	// End:0x19C
	if(Hollow)
	{
		BuildCone(-1, AlignToSide, Sides, CapHeight, InnerRadius, 'Cap');
		// End:0x199
		if(__NFUN_181__(OuterRadius, InnerRadius))
		{
			i = 0;
			J0x12A:

			// End:0x199 [Loop If]
			if(__NFUN_150__(i, Sides))
			{
				Poly4i(1, i, int(__NFUN_173__(float(__NFUN_146__(i, 1)), float(Sides))), int(__NFUN_174__(float(__NFUN_146__(Sides, 1)), __NFUN_173__(float(__NFUN_146__(i, 1)), float(Sides)))), __NFUN_146__(__NFUN_146__(Sides, 1), i), 'Bottom');
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x12A;
			}
		}		
	}
	else
	{
		PolyBegin(1, 'Bottom');
		i = 0;
		J0x1AF:

		// End:0x1D3 [Loop If]
		if(__NFUN_150__(i, Sides))
		{
			Polyi(i);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1AF;
		}
		PolyEnd();
	}
	return EndBrush();
	return;
}
