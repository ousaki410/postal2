Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.CurvedStairBuilder.BuildCurvedStair'
function BuildCurvedStair()
{
	local int direction;

	RotStep.Yaw = __NFUN_145__(int(__NFUN_171__(float(65536), __NFUN_172__(float(AngleOfCurve), 360.0000000))), NumSteps);
	// End:0x55
	if(CounterClockwise)
	{
		__NFUN_159__(RotStep.Yaw, float(-1));
		__NFUN_159__(direction, float(-1));
	}
	InnerStart = GetVertexCount();
	vtx.X = float(InnerRadius);
	X = 0;
	J0x7A:

	// End:0x137 [Loop If]
	if(__NFUN_150__(X, __NFUN_146__(NumSteps, 1)))
	{
		// End:0xA5
		if(__NFUN_154__(X, 0))
		{
			Adjustment = AddToFirstStep;			
		}
		else
		{
			Adjustment = 0;
		}
		NewVtx = __NFUN_276__(vtx, __NFUN_287__(RotStep, float(X)));
		Vertex3f(NewVtx.X, NewVtx.Y, __NFUN_175__(vtx.Z, float(Adjustment)));
		__NFUN_184__(vtx.Z, float(StepHeight));
		Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x7A;
	}
	OuterStart = GetVertexCount();
	vtx.X = float(__NFUN_146__(InnerRadius, StepWidth));
	vtx.Z = 0.0000000;
	X = 0;
	J0x173:

	// End:0x230 [Loop If]
	if(__NFUN_150__(X, __NFUN_146__(NumSteps, 1)))
	{
		// End:0x19E
		if(__NFUN_154__(X, 0))
		{
			Adjustment = AddToFirstStep;			
		}
		else
		{
			Adjustment = 0;
		}
		NewVtx = __NFUN_276__(vtx, __NFUN_287__(RotStep, float(X)));
		Vertex3f(NewVtx.X, NewVtx.Y, __NFUN_175__(vtx.Z, float(Adjustment)));
		__NFUN_184__(vtx.Z, float(StepHeight));
		Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x173;
	}
	BottomInnerStart = GetVertexCount();
	vtx.X = float(InnerRadius);
	vtx.Z = 0.0000000;
	X = 0;
	J0x265:

	// End:0x2CB [Loop If]
	if(__NFUN_150__(X, __NFUN_146__(NumSteps, 1)))
	{
		NewVtx = __NFUN_276__(vtx, __NFUN_287__(RotStep, float(X)));
		Vertex3f(NewVtx.X, NewVtx.Y, __NFUN_175__(vtx.Z, float(AddToFirstStep)));
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x265;
	}
	BottomOuterStart = GetVertexCount();
	vtx.X = float(__NFUN_146__(InnerRadius, StepWidth));
	X = 0;
	J0x2F7:

	// End:0x35D [Loop If]
	if(__NFUN_150__(X, __NFUN_146__(NumSteps, 1)))
	{
		NewVtx = __NFUN_276__(vtx, __NFUN_287__(RotStep, float(X)));
		Vertex3f(NewVtx.X, NewVtx.Y, __NFUN_175__(vtx.Z, float(AddToFirstStep)));
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x2F7;
	}
	X = 0;
	J0x364:

	// End:0x51B [Loop If]
	if(__NFUN_150__(X, NumSteps))
	{
		Poly4i(direction, __NFUN_146__(__NFUN_146__(InnerStart, __NFUN_144__(X, 2)), 2), __NFUN_146__(__NFUN_146__(InnerStart, __NFUN_144__(X, 2)), 1), __NFUN_146__(__NFUN_146__(OuterStart, __NFUN_144__(X, 2)), 1), __NFUN_146__(__NFUN_146__(OuterStart, __NFUN_144__(X, 2)), 2), 'steptop');
		Poly4i(direction, __NFUN_146__(__NFUN_146__(InnerStart, __NFUN_144__(X, 2)), 1), __NFUN_146__(InnerStart, __NFUN_144__(X, 2)), __NFUN_146__(OuterStart, __NFUN_144__(X, 2)), __NFUN_146__(__NFUN_146__(OuterStart, __NFUN_144__(X, 2)), 1), 'stepfront');
		Poly4i(direction, __NFUN_146__(BottomInnerStart, X), __NFUN_146__(__NFUN_146__(InnerStart, __NFUN_144__(X, 2)), 1), __NFUN_146__(__NFUN_146__(InnerStart, __NFUN_144__(X, 2)), 2), __NFUN_146__(__NFUN_146__(BottomInnerStart, X), 1), 'innercurve');
		Poly4i(direction, __NFUN_146__(__NFUN_146__(OuterStart, __NFUN_144__(X, 2)), 1), __NFUN_146__(BottomOuterStart, X), __NFUN_146__(__NFUN_146__(BottomOuterStart, X), 1), __NFUN_146__(__NFUN_146__(OuterStart, __NFUN_144__(X, 2)), 2), 'outercurve');
		Poly4i(direction, __NFUN_146__(BottomInnerStart, X), __NFUN_146__(__NFUN_146__(BottomInnerStart, X), 1), __NFUN_146__(__NFUN_146__(BottomOuterStart, X), 1), __NFUN_146__(BottomOuterStart, X), 'Bottom');
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x364;
	}
	Poly4i(direction, __NFUN_146__(BottomInnerStart, NumSteps), __NFUN_146__(InnerStart, __NFUN_144__(NumSteps, 2)), __NFUN_146__(OuterStart, __NFUN_144__(NumSteps, 2)), __NFUN_146__(BottomOuterStart, NumSteps), 'back');
	return;
}
