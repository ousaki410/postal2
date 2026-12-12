Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.RenderFadeScreen'
function RenderFadeScreen()
{
	local @NULL Canvas;

	// End:0xDF
	if(__NFUN_130__(__NFUN_130__(bFadeScreen, __NFUN_176__(Alpha, 255.0000000)), bEnableRender))
	{
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255, byte(__NFUN_175__(float(256), Alpha)));
		Canvas.SetPos(0.0000000, 0.0000000);
		Tex = Texture(FadeScreenMat);
		Canvas.__NFUN_466__(Tex, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(Tex.USize), float(Tex.VSize));
	}
	return;
}
