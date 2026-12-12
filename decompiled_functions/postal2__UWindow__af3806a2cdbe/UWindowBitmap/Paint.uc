Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowBitmap.Paint'
function Paint()
{
	local @NULL C;

	// End:0x2E
	if(bAlpha)
	{
		C.Style = 5;
		C.DrawColor = DrawColor;
	}
	// End:0x122
	if(bModernNoStretch)
	{
		// End:0x96
		if(__NFUN_119__(TileTex, none))
		{
			DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, WinWidth, WinHeight, float(R.X), float(R.Y), float(R.W), float(R.H), TileTex);
		}
		NearestFourByThree = __NFUN_171__(1.3333334, __NFUN_171__(WinHeight, float(1)));
		offsetX = __NFUN_175__(__NFUN_172__(WinWidth, float(2)), __NFUN_172__(NearestFourByThree, float(2)));
		DrawStretchedTextureSegment(C, offsetX, 0.0000000, NearestFourByThree, WinHeight, float(R.X), float(R.Y), float(R.W), float(R.H), t);		
	}
	else
	{
		// End:0x202
		if(bFit)
		{
			Scale = __NFUN_244__(__NFUN_172__(WinWidth, float(R.W)), __NFUN_172__(WinHeight, float(R.H)));
			DrawStretchedTextureSegment(C, __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_171__(float(R.W), Scale)), float(2)), __NFUN_172__(__NFUN_175__(WinHeight, __NFUN_171__(float(R.H), Scale)), float(2)), __NFUN_171__(float(R.W), Scale), __NFUN_171__(float(R.H), Scale), float(R.X), float(R.Y), float(R.W), float(R.H), t);			
		}
		else
		{
			// End:0x262
			if(bStretch)
			{
				DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, WinWidth, WinHeight, float(R.X), float(R.Y), float(R.W), float(R.H), t);				
			}
			else
			{
				// End:0x2F8
				if(bCenter)
				{
					DrawStretchedTextureSegment(C, __NFUN_172__(__NFUN_175__(WinWidth, float(R.W)), float(2)), __NFUN_172__(__NFUN_175__(WinHeight, float(R.H)), float(2)), float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);					
				}
				else
				{
					DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
				}
			}
		}
	}
	// End:0x38B
	if(bAlpha)
	{
		C.Style = 1;
		C.SetDrawColor(255, 255, 255, 255);
	}
	return;
}
