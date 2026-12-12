Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.GetKillerController'
function GetKillerController()
{
	local @NULL ReturnValue;

	// End:0x11
	if(__NFUN_119__(Controller, none))
	{
		return Controller;
	}
	// End:0x22
	if(__NFUN_119__(OldController, none))
	{
		return OldController;
	}
	return none;
	return;
}
