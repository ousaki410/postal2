Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHSliderControl.Paint'
function Paint()
{
	local @NULL C;

	t = GetLookAndFeelTexture();
	// End:0x2D
	if(__NFUN_123__(Text, ""))
	{
		LookAndFeel.Control_DrawText(self, C);
	}
	R = LookAndFeel.HLine;
	fSliderHeight = float(R.H);
	DrawStretchedTextureSegment(C, SliderDrawX, SliderDrawY, SliderWidth, fSliderHeight, float(R.X), float(R.Y), float(R.W), float(R.H), t);
	// End:0x1DB
	if(__NFUN_130__(__NFUN_181__(fTickLen, float(0)), __NFUN_151__(Step, 0)))
	{
		fRange = __NFUN_175__(MaxValue, MinValue);
		// End:0x1DB
		if(__NFUN_176__(__NFUN_172__(fRange, float(Step)), __NFUN_172__(SliderWidth, float(4))))
		{
			R = LookAndFeel.HLine;
			fScale = __NFUN_172__(__NFUN_175__(SliderWidth, float(1)), fRange);
			fTickHeight = __NFUN_171__(fTickLen, float(4));
			fIter = 0.0000000;
			J0x138:

			// End:0x1DB [Loop If]
			if(__NFUN_178__(fIter, fRange))
			{
				DrawStretchedTextureSegment(C, __NFUN_174__(SliderDrawX, __NFUN_171__(fIter, fScale)), __NFUN_175__(__NFUN_174__(SliderDrawY, __NFUN_172__(fSliderHeight, float(2))), __NFUN_172__(fTickHeight, float(2))), float(R.W), fTickHeight, float(R.X), float(R.Y), float(R.W), float(R.H), t);
				__NFUN_184__(fIter, float(Step));
				// [Loop Continue]
				goto J0x138;
			}
		}
	}
	DrawUpBevel(C, TrackStart, __NFUN_175__(__NFUN_174__(SliderDrawY, __NFUN_172__(fSliderHeight, float(2))), __NFUN_172__(TrackHeight, float(2))), TrackWidth, TrackHeight, t);
	// End:0x297
	if(bDisplayVal)
	{
		OldColor = C.DrawColor;
		C.DrawColor = ValColor;
		C.DrawColor.A = OldColor.A;
		ClipText(C, ValX, ValY, GetValText());
		C.DrawColor = OldColor;
	}
	return;
}
