Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawLocalMessage'
function DrawLocalMessage()
{
	local @NULL Canvas;

	Canvas.bCenter = false;
	// End:0x47
	if(CategoryFormats[Category].bAlwaysUseColor)
	{
		Canvas.DrawColor = CategoryFormats[Category].Color;		
	}
	else
	{
		Canvas.DrawColor = LocalMessages[i].DrawColor;
	}
	// End:0xCF
	if(LocalMessages[i].Message.default.bFadeMessage)
	{
		Canvas.Style = 3;
		FadeOut = __NFUN_172__(__NFUN_175__(LocalMessages[i].EndOfLife, Level.TimeSeconds), LocalMessages[i].Lifetime);		
	}
	else
	{
		Canvas.Style = 1;
		FadeOut = 1.0000000;
	}
	Canvas.DrawColor = __NFUN_552__(Canvas.DrawColor, FadeOut);
	Canvas.Font = MyFont.GetFont(CategoryFormats[Category].FontSize, CategoryFormats[Category].bPlainFont, CanvasWidth);
	Canvas.__NFUN_464__(LocalMessages[i].StringMessage, XL, YL);
	PositionLocalMessage(Canvas, Category, CatItem, XL, YL, X, Y);
	Canvas.SetPos(X, Y);
	// End:0x207
	if(__NFUN_129__(LocalMessages[i].Message.default.bComplexString))
	{
		MyFont.DrawText(Canvas, LocalMessages[i].StringMessage, FadeOut);		
	}
	else
	{
		LocalMessages[i].Message.static.RenderComplexMessage(Canvas, XL, YL, LocalMessages[i].StringMessage, LocalMessages[i].Switch, LocalMessages[i].RelatedPRI_1, LocalMessages[i].RelatedPRI_2, LocalMessages[i].OptionalObject);
	}
	LocalMessages[i].bDrawn = true;
	return;
}
