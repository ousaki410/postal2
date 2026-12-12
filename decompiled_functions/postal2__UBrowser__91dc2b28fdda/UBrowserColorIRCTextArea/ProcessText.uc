Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserColorIRCTextArea.ProcessText'
function ProcessText()
{
	local string Text;

	i = __NFUN_126__(Text, "http://");
	MultiInStr(Text, "www.", i);
	MultiInStr(Text, "postal2://", i);
	MultiInStr(Text, "ftp://", i);
	MultiInStr(Text, "ftp.", i);
	MultiInStr(Text, "telnet://", i);
	bBold = MultiInStr(Text, __NFUN_236__(2), i);
	bColor = MultiInStr(Text, __NFUN_236__(3), i);
	// End:0xD8
	if(bColor)
	{
		bBold = false;
	}
	bNormal = MultiInStr(Text, __NFUN_236__(15), i);
	// End:0x10C
	if(bNormal)
	{
		bBold = false;
		bColor = false;
	}
	bReverse = MultiInStr(Text, __NFUN_236__(22), i);
	// End:0x148
	if(bReverse)
	{
		bBold = false;
		bColor = false;
		bNormal = false;
	}
	bUnderline = MultiInStr(Text, __NFUN_236__(31), i);
	// End:0x18C
	if(bUnderline)
	{
		bBold = false;
		bColor = false;
		bNormal = false;
		bReverse = false;
	}
	// End:0x1B1
	if(__NFUN_154__(i, -1))
	{
		NextBlock = Text;
		Text = "";		
	}
	else
	{
		// End:0x5F1
		if(__NFUN_154__(i, 0))
		{
			// End:0x1F0
			if(__NFUN_132__(__NFUN_132__(__NFUN_132__(bUnderline, bBold), bNormal), bReverse))
			{
				i = 1;				
			}
			else
			{
				// End:0x263
				if(bColor)
				{
					i = 1;
					J0x200:

					// End:0x244 [Loop If]
					if(__NFUN_150__(i, __NFUN_125__(Text)))
					{
						// End:0x23A
						if(__NFUN_154__(__NFUN_126__(",0123456789", __NFUN_127__(Text, i, 1)), -1))
						{
							// [Explicit Break]
							goto J0x244;
						}
						__NFUN_165__(i);
						// [Loop Continue]
						goto J0x200;
					}
					J0x244:

					// End:0x260
					if(__NFUN_154__(i, __NFUN_125__(Text)))
					{
						i = -1;
					}					
				}
				else
				{
					i = __NFUN_126__(Text, " ");
					MultiInStr(Text, __NFUN_236__(2), i);
					MultiInStr(Text, __NFUN_236__(3), i);
					MultiInStr(Text, __NFUN_236__(15), i);
					MultiInStr(Text, __NFUN_236__(31), i);
				}
			}
			// End:0x2E8
			if(__NFUN_154__(i, -1))
			{
				NextBlock = Text;
				Text = "";				
			}
			else
			{
				NextBlock = __NFUN_128__(Text, i);
				Text = __NFUN_127__(Text, i);
			}
			// End:0x44B
			if(bColor)
			{
				NextBlock = __NFUN_127__(NextBlock, 1);
				// End:0x356
				if(__NFUN_122__(NextBlock, ""))
				{
					// End:0x34B
					if(__NFUN_155__(int(ColorState), 0))
					{
						NextBlock = "</font>";
					}
					ColorState = 0;					
				}
				else
				{
					ColorState = 1;
					i = __NFUN_126__(NextBlock, ",");
					// End:0x393
					if(__NFUN_154__(i, -1))
					{
						FG = GetColorString(int(NextBlock));						
					}
					else
					{
						FG = GetColorString(int(__NFUN_128__(NextBlock, i)));
						BG = GetColorString(int(__NFUN_127__(NextBlock, __NFUN_146__(i, 1))));
					}
					// End:0x3E5
					if(__NFUN_122__(FG, ""))
					{
						FG = "#ffffff";
					}
					// End:0x414
					if(__NFUN_122__(BG, ""))
					{
						NextBlock = __NFUN_112__(__NFUN_112__("<font color=", FG), ">");						
					}
					else
					{
						NextBlock = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("<font color=", FG), " bgcolor="), BG), ">");
					}
				}				
			}
			else
			{
				// End:0x493
				if(bUnderline)
				{
					// End:0x470
					if(__NFUN_155__(int(UnderlineState), 0))
					{
						NextBlock = "</u>";						
					}
					else
					{
						NextBlock = "<u>";
					}
					UnderlineState = byte(__NFUN_147__(int(1), int(UnderlineState)));					
				}
				else
				{
					// End:0x4DB
					if(bBold)
					{
						// End:0x4B8
						if(__NFUN_155__(int(BoldState), 0))
						{
							NextBlock = "</b>";							
						}
						else
						{
							NextBlock = "<b>";
						}
						BoldState = byte(__NFUN_147__(int(1), int(BoldState)));						
					}
					else
					{
						// End:0x555
						if(bNormal)
						{
							NextBlock = "";
							// End:0x505
							if(__NFUN_155__(int(BoldState), 0))
							{
								NextBlock = "</b>";
							}
							BoldState = 0;
							// End:0x526
							if(__NFUN_155__(int(UnderlineState), 0))
							{
								NextBlock = "</b>";
							}
							UnderlineState = 0;
							// End:0x54A
							if(__NFUN_155__(int(ColorState), 0))
							{
								NextBlock = "</font>";
							}
							ColorState = 0;							
						}
						else
						{
							// End:0x5C1
							if(bReverse)
							{
								// End:0x57D
								if(__NFUN_155__(int(ColorState), 0))
								{
									NextBlock = "</font>";									
								}
								else
								{
									NextBlock = "<font color=#000000 bgcolor=#ffffff>";
								}
								ColorState = byte(__NFUN_147__(int(1), int(ColorState)));								
							}
							else
							{
								NextBlock = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("<a href=\"", NextBlock), "\">"), NextBlock), "</a>");
							}
						}
					}
				}
			}			
		}
		else
		{
			NextBlock = __NFUN_128__(Text, i);
			Text = __NFUN_127__(Text, i);
		}
	}
	return;
}
