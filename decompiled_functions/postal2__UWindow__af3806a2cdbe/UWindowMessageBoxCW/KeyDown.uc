Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBoxCW.KeyDown'
function KeyDown()
{
	local int Key;

	P = UWindowMessageBox(ParentWindow);
	// End:0x7F
	if(__NFUN_130__(__NFUN_154__(Key, int(GetPlayerOwner().Player.Console.13)), __NFUN_155__(int(EnterResult), int(0))))
	{
		P = UWindowMessageBox(ParentWindow);
		P.Result = EnterResult;
		P.Close();
	}
	return;
}
