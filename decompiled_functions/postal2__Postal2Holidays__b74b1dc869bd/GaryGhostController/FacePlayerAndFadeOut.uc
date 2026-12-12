Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.GaryGhostController.FacePlayerAndFadeOut'
function FacePlayerAndFadeOut()
{
	local @NULL FaceMe;

	// End:0x35
	if(__NFUN_132__(__NFUN_114__(FaceMe.Controller, none), __NFUN_129__(FaceMe.Controller.bIsPlayer)))
	{
		return;
	}
	// End:0x4F
	if(__NFUN_132__(__NFUN_281__('TurnToFacePlayer'), __NFUN_281__('FadeOut')))
	{
		return;
	}
	// End:0x62
	if(__NFUN_129__(Pawn.__NFUN_532__()))
	{
		return;
	}
	Focus = FaceMe;
	__NFUN_113__('TurnToFacePlayer');
	return;
}
