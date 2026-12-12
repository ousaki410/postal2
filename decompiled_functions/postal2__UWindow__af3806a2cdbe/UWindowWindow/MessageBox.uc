Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.MessageBox'
function MessageBox()
{
	local string Title;

	W = UWindowMessageBox(Root.CreateWindow(Class'UWindow.UWindowMessageBox', 100.0000000, 100.0000000, 100.0000000, 100.0000000, self));
	W.SetupMessageBox(Title, Message, Buttons, ESCResult, EnterResult, TimeOut);
	f = UWindowFramedWindow(GetParent(Class'UWindow.UWindowFramedWindow'));
	// End:0x99
	if(__NFUN_119__(f, none))
	{
		f.ShowModal(W);		
	}
	else
	{
		Root.ShowModal(W);
	}
	return W;
	return;
}
