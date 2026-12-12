Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.DrawIconsOverText'
function DrawIconsOverText()
{
	local @NULL Canvas;

	SaveX = Canvas.CurX;
	SaveY = Canvas.CurY;
	SaveColor = Canvas.DrawColor;
	Canvas.SetDrawColor(255, 255, 255, 255);
	i = 0;
	J0x5A:

	// End:0x29D [Loop If]
	if(__NFUN_150__(i, ButtonPos.Length))
	{
		// End:0x9F
		if(__NFUN_130__(__NFUN_181__(UseX, float(0)), __NFUN_181__(UseY, float(0))))
		{
			X = UseX;
			Y = UseY;			
		}
		else
		{
			X = ButtonVec[i].X;
			Y = ButtonVec[i].Y;
		}
		// End:0x104
		if(__NFUN_122__(ButtonPos[i], ""))
		{
			Canvas.__NFUN_464__(" ", XL, YL);
			XL = 0.0000000;			
		}
		else
		{
			Canvas.__NFUN_464__(ButtonPos[i], XL, YL);
		}
		__NFUN_184__(X, XL);
		__NFUN_185__(Y, __NFUN_172__(YL, 4.0000000));
		UseScale = __NFUN_172__(YL, float(ButtonTex[i].VSize));
		__NFUN_182__(UseScale, 1.5000000);
		Canvas.__NFUN_464__("    ", XL2, YL2);
		__NFUN_184__(X, __NFUN_175__(__NFUN_172__(XL2, 2.0000000), __NFUN_172__(__NFUN_171__(UseScale, float(ButtonTex[i].USize)), 2.0000000)));
		Canvas.SetPos(X, Y);
		// End:0x274
		if(bClipped)
		{
			Canvas.__NFUN_468__(ButtonTex[i], __NFUN_171__(float(ButtonTex[i].USize), UseScale), __NFUN_171__(float(ButtonTex[i].VSize), UseScale), 0.0000000, 0.0000000, float(ButtonTex[i].USize), float(ButtonTex[i].VSize));
			// [Explicit Continue]
			goto J0x293;
		}
		Canvas.DrawIcon(ButtonTex[i], UseScale);
		J0x293:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5A;
	}
	Canvas.SetPos(SaveX, SaveY);
	Canvas.DrawColor = SaveColor;
	ButtonPos.Length = 0;
	ButtonTex.Length = 0;
	return;
}
