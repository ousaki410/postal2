Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageBuy.ImageClick'
function ImageClick()
{
	local float X;

	// End:0x3F
	if(__NFUN_150__(BuyNum, 2))
	{
		__NFUN_165__(BuyNum);
		ImageArea.t = Texture(DynamicLoadObject(string(BuyImageName[BuyNum]), Class'Engine.Texture'));
	}
	// End:0x69
	if(__NFUN_154__(BuyNum, 2))
	{
		BuyChoice.ShowWindow();
		ExitChoice.ShowWindow();
	}
	return;
}
