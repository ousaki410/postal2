Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DisplayMessages'
function DisplayMessages()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0xF3 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x2B
		if(__NFUN_122__(TextMessages[i], ""))
		{
			// [Explicit Break]
			goto J0xF3;
			// [Explicit Continue]
			goto J0xE9;
		}
		// End:0xE9
		if(__NFUN_176__(MessageLife[i], Level.TimeSeconds))
		{
			TextMessages[i] = "";
			// End:0xD8
			if(__NFUN_150__(i, __NFUN_147__(4, 1)))
			{
				j = i;
				J0x71:

				// End:0xD8 [Loop If]
				if(__NFUN_150__(j, __NFUN_147__(4, 1)))
				{
					TextMessages[j] = TextMessages[__NFUN_146__(j, 1)];
					MessageLife[j] = MessageLife[__NFUN_146__(j, 1)];
					TextMessageColors[j] = TextMessageColors[__NFUN_146__(j, 1)];
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x71;
				}
			}
			TextMessages[__NFUN_147__(4, 1)] = "";
			// [Explicit Break]
			goto J0xF3;
		}
		J0xE9:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xF3:

	Canvas.Style = 1;
	Canvas.Font = MyFont.GetFont(CategoryFormats[0].FontSize, CategoryFormats[0].bPlainFont, CanvasWidth);
	Canvas.bCenter = false;
	i = 0;
	J0x158:

	// End:0x223 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x216
		if(__NFUN_123__(TextMessages[i], ""))
		{
			Canvas.DrawColor = TextMessageColors[i];
			Canvas.__NFUN_464__(TextMessages[i], XL, YL);
			PositionLocalMessage(Canvas, 0, i, XL, YL, X, Y);
			Canvas.SetPos(X, Y);
			MyFont.DrawText(Canvas, TextMessages[i], 1.0000000);
			// [Explicit Continue]
			goto J0x219;
		}
		// [Explicit Break]
		goto J0x223;
		J0x219:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x158;
	}
	J0x223:

	return;
}
