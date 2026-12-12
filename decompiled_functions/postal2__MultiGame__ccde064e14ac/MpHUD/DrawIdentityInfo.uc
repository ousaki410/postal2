Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.DrawIdentityInfo'
simulated function DrawIdentityInfo()
{
	local @NULL Canvas;

	Str = PRI.PlayerName;
	// End:0x49
	if(bPlayersSorted)
	{
		Str = __NFUN_112__(__NFUN_112__(__NFUN_112__(Str, " ("), GetRankingString(PRI.Ranking)), ")");
	}
	Y = __NFUN_171__(Canvas.ClipY, IdentityInfoPY);
	Canvas.DrawColor = MyFont.TextColor;
	Fade = __NFUN_172__(IdentityFadeTime, IdentityFadeDuration);
	Canvas.DrawColor.A = byte(__NFUN_171__(Fade, float(128)));
	// End:0x17A
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.Style = 5;
		Canvas.bCenter = false;
		Canvas.Font = MyFont.GetFont(0, true, Canvas.ClipX);
		Canvas.__NFUN_464__(Str, XL, YL);
		Canvas.SetPos(__NFUN_172__(__NFUN_175__(Canvas.ClipX, XL), float(2)), Y);
		Canvas.__NFUN_465__(Str);
	}
	return;
}
