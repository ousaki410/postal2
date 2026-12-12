Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.CharacterWindow.Paint'
function Paint()
{
	local @NULL C;

	super.Paint(C, X, Y);
	// End:0x11C
	if(__NFUN_130__(__NFUN_119__(Character, none), P2RootWindow(Root).IsMenuShowing()))
	{
		C.Style = 1;
		C.SetDrawColor(255, 255, 255);
		PC = Root.ViewportOwner.Actor;
		PC.PlayerCalcView(ViewTarget, CameraLocation, CameraRotation);
		__NFUN_161__(CameraRotation.Pitch, 150);
		Character.__NFUN_267__(__NFUN_215__(CameraLocation, __NFUN_213__(6.8000002, Vector(CameraRotation))));
		__NFUN_161__(CameraRotation.Yaw, 32768);
		CameraRotation.Pitch = __NFUN_143__(CameraRotation.Pitch);
		Character.__NFUN_299__(__NFUN_316__(CameraRotation, Rotation));
		C.__NFUN_467__(Character, false);
	}
	return;
}
