Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPHud.HitByFlashBang'
function HitByFlashBang()
{
	// End:0x21
	if(__NFUN_181__(FlashbangStartTime, float(0)))
	{
		OurPlayer.RemoveCameraEffect(FlashbangEffect);
	}
	FlashbangStartTime = Level.TimeSeconds;
	OurPlayer.AddCameraEffect(FlashbangEffect);
	PlayFlashbangSound(FlashbangRing, 7.5000000);
	return;
}
