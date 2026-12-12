Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuDialogClientWindow.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	TC.R = 0;
	TC.G = 0;
	TC.B = 0;
	TC.A = 255;
	// End:0x66
	if(__NFUN_154__(int(E), 8))
	{
		C.SetTextColor(TC);
	}
	// End:0x9C
	if(__NFUN_130__(__NFUN_154__(int(E), 13), C.MouseIsOver()))
	{
		C.SetTextColor(TC);
	}
	// End:0xBE
	if(__NFUN_154__(int(E), 9))
	{
		C.SetTextColor(TC);
	}
	return;
}
