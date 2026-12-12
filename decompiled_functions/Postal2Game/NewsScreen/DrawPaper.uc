Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.NewsScreen.DrawPaper'
function DrawPaper()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.SetDrawColor(255, 255, 255);
	screen.X = X;
	screen.Y = Y;
	screen.Z = 0.0000000;
	world = ScreenToWorld(screen);
	__NFUN_221__(world, 2.0000000);
	Paper.SetDrawScale(Size);
	ViewportOwner.Actor.PlayerCalcView(ViewTarget, CameraLocation, CameraRotation);
	Paper.__NFUN_267__(__NFUN_215__(CameraLocation, world));
	CameraRotation.Roll = int(Spin);
	Paper.__NFUN_299__(CameraRotation);
	Canvas.__NFUN_467__(Paper, false);
	return;
}
