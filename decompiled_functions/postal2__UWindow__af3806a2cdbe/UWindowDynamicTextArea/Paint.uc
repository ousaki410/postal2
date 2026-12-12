Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.Paint'
function Paint()
{
	local @NULL C;

	C.DrawColor = TextColor;
	// End:0x36
	if(__NFUN_119__(AbsoluteFont, none))
	{
		C.Font = AbsoluteFont;		
	}
	else
	{
		C.Font = Root.Fonts[Font];
	}
	// End:0xA6
	if(__NFUN_132__(__NFUN_181__(OldW, WinWidth), __NFUN_181__(OldH, WinHeight)))
	{
		WordWrap(C, true);
		OldW = WinWidth;
		OldH = WinHeight;
		bWrapped = true;		
	}
	else
	{
		// End:0xC3
		if(bDirty)
		{
			WordWrap(C, false);
			bWrapped = true;
		}
	}
	// End:0x1BB
	if(bWrapped)
	{
		TextAreaTextSize(C, "A", Junk, DefaultTextHeight);
		VisibleRows = int(__NFUN_172__(WinHeight, DefaultTextHeight));
		Count = List.Count();
		VertSB.SetRange(0.0000000, float(Count), float(VisibleRows));
		// End:0x175
		if(bScrollOnResize)
		{
			// End:0x158
			if(bTopCentric)
			{
				VertSB.pos = 0.0000000;				
			}
			else
			{
				VertSB.pos = VertSB.MaxPos;
			}
		}
		// End:0x1BB
		if(__NFUN_130__(bAutoScrollbar, __NFUN_129__(bVariableRowHeight)))
		{
			// End:0x1AC
			if(__NFUN_152__(Count, VisibleRows))
			{
				VertSB.HideWindow();				
			}
			else
			{
				VertSB.ShowWindow();
			}
		}
	}
	// End:0x397
	if(bTopCentric)
	{
		SkipCount = int(VertSB.pos);
		L = UWindowDynamicTextRow(List.Next);
		i = 0;
		J0x1FA:

		// End:0x239 [Loop If]
		if(__NFUN_130__(__NFUN_150__(i, SkipCount), __NFUN_119__(L, none)))
		{
			L = UWindowDynamicTextRow(L.Next);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1FA;
		}
		// End:0x27B
		if(__NFUN_130__(bVCenter, __NFUN_152__(Count, VisibleRows)))
		{
			Y = float(int(__NFUN_172__(__NFUN_175__(WinHeight, __NFUN_171__(float(Count), DefaultTextHeight)), float(2))));			
		}
		else
		{
			Y = 1.0000000;
		}
		DrawCount = 0;
		J0x28D:

		// End:0x2F5 [Loop If]
		if(__NFUN_176__(Y, WinHeight))
		{
			__NFUN_165__(DrawCount);
			// End:0x2E6
			if(__NFUN_119__(L, none))
			{
				__NFUN_184__(Y, DrawTextLine(C, L, Y));
				L = UWindowDynamicTextRow(L.Next);				
			}
			else
			{
				__NFUN_184__(Y, DefaultTextHeight);
			}
			// [Loop Continue]
			goto J0x28D;
		}
		// End:0x394
		if(bVariableRowHeight)
		{
			VisibleRows = __NFUN_147__(DrawCount, 1);
			J0x30C:

			// End:0x339 [Loop If]
			if(__NFUN_177__(__NFUN_174__(VertSB.pos, float(VisibleRows)), float(Count)))
			{
				__NFUN_166__(VisibleRows);
				// [Loop Continue]
				goto J0x30C;
			}
			VertSB.SetRange(0.0000000, float(Count), float(VisibleRows));
			// End:0x394
			if(bAutoScrollbar)
			{
				// End:0x385
				if(__NFUN_152__(Count, VisibleRows))
				{
					VertSB.HideWindow();					
				}
				else
				{
					VertSB.ShowWindow();
				}
			}
		}		
	}
	else
	{
		SkipCount = __NFUN_250__(0, int(__NFUN_175__(float(Count), __NFUN_174__(float(VisibleRows), VertSB.pos))));
		L = UWindowDynamicTextRow(List.Last);
		i = 0;
		J0x3E2:

		// End:0x425 [Loop If]
		if(__NFUN_130__(__NFUN_150__(i, SkipCount), __NFUN_119__(L, List)))
		{
			L = UWindowDynamicTextRow(L.Prev);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3E2;
		}
		Y = __NFUN_175__(WinHeight, DefaultTextHeight);
		J0x437:

		// End:0x4A9 [Loop If]
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(L, List), __NFUN_119__(L, none)), __NFUN_177__(Y, __NFUN_169__(DefaultTextHeight))))
		{
			DrawTextLine(C, L, Y);
			Y = __NFUN_175__(Y, DefaultTextHeight);
			L = UWindowDynamicTextRow(L.Prev);
			// [Loop Continue]
			goto J0x437;
		}
	}
	return;
}
