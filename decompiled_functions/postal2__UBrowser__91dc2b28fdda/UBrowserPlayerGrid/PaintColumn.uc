Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPlayerGrid.PaintColumn'
function PaintColumn()
{
	local @NULL C;

	C.Font = Root.Fonts[8];
	// End:0x42
	if(bShowHorizSB)
	{
		BottomMargin = int(LookAndFeel.Size_ScrollbarWidth);		
	}
	else
	{
		BottomMargin = 0;
	}
	TopMargin = LookAndFeel.ColumnHeadingHeight;
	Server = UBrowserInfoClientWindow(GetParent(Class'UBrowser.UBrowserInfoClientWindow')).Server;
	// End:0x89
	if(__NFUN_114__(Server, none))
	{
		return;
	}
	PlayerList = Server.PlayerList;
	// End:0xAA
	if(__NFUN_114__(PlayerList, none))
	{
		return;
	}
	Count = PlayerList.Count();
	// End:0xFA
	if(__NFUN_178__(ngSecretColumn.WinWidth, float(1)))
	{
		ngSecretColumn.ShowWindow();
		ngSecretColumn.WinWidth = float(ngSecretWidth);
	}
	Visible = int(__NFUN_172__(__NFUN_175__(WinHeight, float(__NFUN_146__(TopMargin, BottomMargin))), RowHeight));
	VertSB.SetRange(0.0000000, float(__NFUN_146__(Count, 1)), float(Visible));
	TopRow = int(VertSB.pos);
	Skipped = 0;
	Y = 1;
	L = UBrowserPlayerList(PlayerList.Next);
	J0x180:

	// End:0x418 [Loop If]
	if(__NFUN_130__(__NFUN_176__(float(Y), __NFUN_175__(__NFUN_175__(__NFUN_174__(RowHeight, WinHeight), RowHeight), float(__NFUN_146__(TopMargin, BottomMargin)))), __NFUN_119__(L, none)))
	{
		// End:0x3F5
		if(__NFUN_179__(float(Skipped), VertSB.pos))
		{
			switch(Column.ColumnNum)
			{
				// End:0x222
				case 0:
					Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), L.PlayerName);
					// End:0x3DF
					break;
				// End:0x260
				case 1:
					Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), string(L.PlayerFrags));
					// End:0x3DF
					break;
				// End:0x29F
				case 2:
					Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), string(L.PlayerPing));
					// End:0x3DF
					break;
				// End:0x2DC
				case 3:
					Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), L.PlayerTeam);
					// End:0x3DF
					break;
				// End:0x319
				case 4:
					Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), L.PlayerCharacter);
					// End:0x3DF
					break;
				// End:0x3DC
				case 5:
					// End:0x365
					if(__NFUN_124__(L.PlayerStats, "bot"))
					{
						Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), BotText);						
					}
					else
					{
						// End:0x3AD
						if(__NFUN_124__(L.PlayerStats, "true"))
						{
							Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), EnabledText);							
						}
						else
						{
							Column.ClipText(C, 2.0000000, float(__NFUN_146__(Y, TopMargin)), DisabledText);
						}
					}
					// End:0x3DF
					break;
				// End:0xFFFF
				default:
					break;
			}
			Y = int(__NFUN_174__(float(Y), RowHeight));
		}
		__NFUN_165__(Skipped);
		L = UBrowserPlayerList(L.Next);
		// [Loop Continue]
		goto J0x180;
	}
	return;
}
