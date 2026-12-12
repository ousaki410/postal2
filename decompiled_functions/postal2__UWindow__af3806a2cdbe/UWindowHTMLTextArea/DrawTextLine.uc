Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.DrawTextLine'
function DrawTextLine()
{
	local @NULL C;

	RowHeight = 0.0000000;
	CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
	// End:0xB6
	if(CurrentStyle.bCenter)
	{
		W = CalcHTMLTextWidth(C, L.Text, CurrentStyle);
		// End:0x97
		if(VertSB.bWindowVisible)
		{
			X = float(int(__NFUN_172__(__NFUN_175__(__NFUN_175__(WinWidth, VertSB.WinWidth), W), float(2))));			
		}
		else
		{
			X = float(int(__NFUN_172__(__NFUN_175__(WinWidth, W), float(2))));
		}		
	}
	else
	{
		X = 2.0000000;
	}
	// End:0x105
	if(__NFUN_177__(GetEntryLevel().TimeSeconds, __NFUN_174__(LastBlinkTime, 0.5000000)))
	{
		bShowBlink = __NFUN_129__(bShowBlink);
		LastBlinkTime = GetEntryLevel().TimeSeconds;
	}
	// End:0x132
	if(__NFUN_122__(UWindowHTMLTextRow(L).DisplayString, ""))
	{
		SetCanvasStyle(C, CurrentStyle);		
	}
	else
	{
		J0x132:

		// End:0x3DB [Loop If]
		if(__NFUN_150__(DisplayPos, __NFUN_125__(UWindowHTMLTextRow(L).DisplayString)))
		{
			i = ReadStyleText(UWindowHTMLTextRow(L).StyleString, StylePos, CurrentStyle);
			S = __NFUN_127__(UWindowHTMLTextRow(L).DisplayString, DisplayPos, i);
			__NFUN_161__(DisplayPos, i);
			SetCanvasStyle(C, CurrentStyle);
			TextAreaTextSize(C, S, W, H);
			// End:0x1EF
			if(__NFUN_177__(H, RowHeight))
			{
				RowHeight = H;
			}
			// End:0x2CD
			if(CurrentStyle.bLink)
			{
				GetMouseXY(MouseX, MouseY);
				// End:0x2CD
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_176__(X, MouseX), __NFUN_177__(__NFUN_174__(X, W), MouseX)), __NFUN_176__(Y, MouseY)), __NFUN_177__(__NFUN_174__(Y, H), MouseY)))
				{
					Cursor = Root.HandCursor;
					OverURL(CurrentStyle.LinkDestination);
					// End:0x2CD
					if(__NFUN_132__(bMouseDown, bReleased))
					{
						// End:0x2B9
						if(bReleased)
						{
							ProcessURL(CurrentStyle.LinkDestination);
							bReleased = false;							
						}
						else
						{
							C.DrawColor = ALinkColor;
						}
					}
				}
			}
			// End:0x349
			if(CurrentStyle.BGColor != BGColor)
			{
				OldColor = C.DrawColor;
				C.DrawColor = CurrentStyle.BGColor;
				DrawStretchedTexture(C, X, Y, W, H, Texture'UWindow.WhiteTexture');
				C.DrawColor = OldColor;
			}
			// End:0x37E
			if(__NFUN_132__(__NFUN_129__(CurrentStyle.bBlink), bShowBlink))
			{
				TextAreaClipText(C, X, Y, S);
			}
			// End:0x3CC
			if(__NFUN_132__(CurrentStyle.bLink, CurrentStyle.bUnderline))
			{
				DrawStretchedTexture(C, X, __NFUN_175__(__NFUN_174__(Y, H), float(1)), W, 1.0000000, Texture'UWindow.WhiteTexture');
			}
			__NFUN_184__(X, W);
			// [Loop Continue]
			goto J0x132;
		}
	}
	// End:0x400
	if(__NFUN_180__(RowHeight, float(0)))
	{
		TextAreaTextSize(C, "A", W, RowHeight);
	}
	return RowHeight;
	return;
}
