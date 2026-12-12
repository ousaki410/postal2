Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuError.SetupMessageBox'
function SetupMessageBox()
{
	local string Title;

	Msg1 = Title;
	Msg2 = Message;
	// End:0x40
	if(__NFUN_119__(ErrorMessageBox, none))
	{
		bDontClose = true;
		ErrorMessageBox.Close();
		bDontClose = false;
	}
	// End:0x62
	if(__NFUN_124__(Message, ""))
	{
		Message = Title;
		Title = ErrorText;
	}
	ErrorMessageBox = MessageBox(Title, Message, 2, 3);
	return;
}
