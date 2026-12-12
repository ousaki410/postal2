Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.SplitRowAt'
function SplitRowAt()
{
	local @NULL L;

	N = UWindowDynamicTextRow(L.InsertAfter(RowClass));
	// End:0x4A
	if(__NFUN_114__(L.WrapParent, none))
	{
		N.WrapParent = L;		
	}
	else
	{
		N.WrapParent = L.WrapParent;
	}
	N.Text = __NFUN_127__(L.Text, SplitPos);
	L.Text = __NFUN_128__(L.Text, SplitPos);
	return N;
	return;
}
