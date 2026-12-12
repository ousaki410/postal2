Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.LayoutPlayerSection'
function LayoutPlayerSection()
{
	local @NULL Canvas;

	FontSize = 3;
	J0x08:

	bRepeat = false;
	PlayerFontLg = MyFont.GetFont(FontSize, true, Canvas.ClipX);
	Canvas.Font = PlayerFontLg;
	Canvas.__NFUN_464__("TEST", XL, PlayerFontLgYL);
	PlayerFontMd = MyFont.GetFont(__NFUN_250__(0, __NFUN_147__(FontSize, 1)), true, Canvas.ClipX);
	Canvas.Font = PlayerFontMd;
	Canvas.__NFUN_464__("TEST", XL, PlayerFontMdYL);
	PlayerFontSm = MyFont.GetFont(0, true, Canvas.ClipX);
	Canvas.Font = PlayerFontSm;
	Canvas.__NFUN_464__("TEST", XL, PlayerFontSmYL);
	GetPlayerClientHeight(Canvas, FontSize, MinH, MaxH);
	BorderH = __NFUN_171__(PlayerBorderPH, Canvas.ClipY);
	SpacingH = __NFUN_171__(PlayerSpacingPH, Canvas.ClipY);
	__NFUN_184__(MinH, __NFUN_174__(BorderH, SpacingH));
	__NFUN_184__(MaxH, __NFUN_174__(BorderH, SpacingH));
	PlayerRows = DesiredPlayerRows;
	RowH = __NFUN_172__(AvailableH, float(PlayerRows));
	// End:0x1E9
	if(__NFUN_176__(RowH, MinH))
	{
		PlayerRows = int(__NFUN_172__(AvailableH, MinH));
		RowH = __NFUN_172__(AvailableH, float(PlayerRows));
	}
	// End:0x203
	if(__NFUN_177__(RowH, MaxH))
	{
		RowH = MaxH;
	}
	PlayerRows = __NFUN_249__(DesiredPlayerRows, PlayerRows);
	PlayerRowH = RowH;
	PlayerWindowH = __NFUN_175__(RowH, SpacingH);
	PlayerClientH = __NFUN_175__(__NFUN_175__(RowH, SpacingH), BorderH);
	PlayerWindowW = __NFUN_171__(PlayerWindowPW, Canvas.ClipX);
	// End:0x2D5
	if(__NFUN_150__(PlayerRows, DesiredPlayerRows))
	{
		// End:0x293
		if(__NFUN_151__(FontSize, 2))
		{
			__NFUN_166__(FontSize);
			bRepeat = true;			
		}
		else
		{
			// End:0x2D5
			if(__NFUN_129__(bReservedSpace))
			{
				Canvas.Font = PlayerFontLg;
				__NFUN_185__(AvailableH, __NFUN_174__(PlayerFontLgYL, SpacingH));
				bReservedSpace = true;
				bRepeat = true;
			}
		}
	}
	// End:0x08
	if(!(__NFUN_129__(bRepeat)))
		goto J0x08;
	return;
}
