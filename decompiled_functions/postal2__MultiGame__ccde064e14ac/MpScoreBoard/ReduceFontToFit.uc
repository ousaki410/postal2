Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.ReduceFontToFit'
function ReduceFontToFit()
{
	local @NULL Canvas;

	Canvas.__NFUN_464__(Str, XL, YL);
	J0x1B:

	// End:0xC7 [Loop If]
	if(__NFUN_177__(XL, AvailableWidth))
	{
		// End:0x74
		if(__NFUN_114__(Canvas.Font, PlayerFontLg))
		{
			Canvas.Font = PlayerFontMd;
			Canvas.__NFUN_464__(Str, XL, YL);			
		}
		else
		{
			// End:0xC1
			if(__NFUN_114__(Canvas.Font, PlayerFontMd))
			{
				Canvas.Font = PlayerFontSm;
				Canvas.__NFUN_464__(Str, XL, YL);
				// [Explicit Break]
				goto J0xC7;				
			}
			else
			{
				// [Explicit Break]
				goto J0xC7;
			}
		}
		// [Loop Continue]
		goto J0x1B;
	}
	J0xC7:

	return;
}
