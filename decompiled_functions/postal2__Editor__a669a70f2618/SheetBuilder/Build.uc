Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.SheetBuilder.Build'
event Build()
{
	local bool ReturnValue;

	// End:0x39
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_152__(Height, 0), __NFUN_152__(width, 0)), __NFUN_152__(HorizBreaks, 0)), __NFUN_152__(VertBreaks, 0)))
	{
		return BadParameters();
	}
	BeginBrush(false, GroupName);
	XStep = __NFUN_145__(width, HorizBreaks);
	YStep = __NFUN_145__(Height, VertBreaks);
	Count = 0;
	X = 0;
	J0x77:

	// End:0x45A [Loop If]
	if(__NFUN_150__(X, HorizBreaks))
	{
		Y = 0;
		J0x8D:

		// End:0x450 [Loop If]
		if(__NFUN_150__(Y, VertBreaks))
		{
			// End:0x1C7
			if(__NFUN_154__(int(Axis), int(0)))
			{
				Vertex3f(__NFUN_175__(float(__NFUN_144__(X, XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(float(__NFUN_144__(Y, YStep)), float(__NFUN_145__(Height, 2))), 0.0000000);
				Vertex3f(__NFUN_175__(float(__NFUN_144__(X, XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(__NFUN_171__(float(__NFUN_146__(Y, 1)), float(YStep)), float(__NFUN_145__(Height, 2))), 0.0000000);
				Vertex3f(__NFUN_175__(__NFUN_171__(float(__NFUN_146__(X, 1)), float(XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(__NFUN_171__(float(__NFUN_146__(Y, 1)), float(YStep)), float(__NFUN_145__(Height, 2))), 0.0000000);
				Vertex3f(__NFUN_175__(__NFUN_171__(float(__NFUN_146__(X, 1)), float(XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(float(__NFUN_144__(Y, YStep)), float(__NFUN_145__(Height, 2))), 0.0000000);				
			}
			else
			{
				// End:0x2F2
				if(__NFUN_154__(int(Axis), int(1)))
				{
					Vertex3f(0.0000000, __NFUN_175__(float(__NFUN_144__(X, XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(float(__NFUN_144__(Y, YStep)), float(__NFUN_145__(Height, 2))));
					Vertex3f(0.0000000, __NFUN_175__(float(__NFUN_144__(X, XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(__NFUN_171__(float(__NFUN_146__(Y, 1)), float(YStep)), float(__NFUN_145__(Height, 2))));
					Vertex3f(0.0000000, __NFUN_175__(__NFUN_171__(float(__NFUN_146__(X, 1)), float(XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(__NFUN_171__(float(__NFUN_146__(Y, 1)), float(YStep)), float(__NFUN_145__(Height, 2))));
					Vertex3f(0.0000000, __NFUN_175__(__NFUN_171__(float(__NFUN_146__(X, 1)), float(XStep)), float(__NFUN_145__(width, 2))), __NFUN_175__(float(__NFUN_144__(Y, YStep)), float(__NFUN_145__(Height, 2))));					
				}
				else
				{
					Vertex3f(__NFUN_175__(float(__NFUN_144__(X, XStep)), float(__NFUN_145__(width, 2))), 0.0000000, __NFUN_175__(float(__NFUN_144__(Y, YStep)), float(__NFUN_145__(Height, 2))));
					Vertex3f(__NFUN_175__(float(__NFUN_144__(X, XStep)), float(__NFUN_145__(width, 2))), 0.0000000, __NFUN_175__(__NFUN_171__(float(__NFUN_146__(Y, 1)), float(YStep)), float(__NFUN_145__(Height, 2))));
					Vertex3f(__NFUN_175__(__NFUN_171__(float(__NFUN_146__(X, 1)), float(XStep)), float(__NFUN_145__(width, 2))), 0.0000000, __NFUN_175__(__NFUN_171__(float(__NFUN_146__(Y, 1)), float(YStep)), float(__NFUN_145__(Height, 2))));
					Vertex3f(__NFUN_175__(__NFUN_171__(float(__NFUN_146__(X, 1)), float(XStep)), float(__NFUN_145__(width, 2))), 0.0000000, __NFUN_175__(float(__NFUN_144__(Y, YStep)), float(__NFUN_145__(Height, 2))));
				}
			}
			Poly4i(1, Count, __NFUN_146__(Count, 1), __NFUN_146__(Count, 2), __NFUN_146__(Count, 3), 'Sheet', 264);
			Count = GetVertexCount();
			__NFUN_165__(Y);
			// [Loop Continue]
			goto J0x8D;
		}
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x77;
	}
	return EndBrush();
	return;
}
