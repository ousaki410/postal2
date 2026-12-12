Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.AddText'
function AddText()
{
	local string NewLine;

	bDirty = true;
	i = __NFUN_126__(NewLine, "\\n");
	// End:0x53
	if(__NFUN_155__(i, -1))
	{
		temp = __NFUN_127__(NewLine, __NFUN_146__(i, 2));
		NewLine = __NFUN_128__(NewLine, i);		
	}
	else
	{
		temp = "";
	}
	L = CheckMaxRows();
	// End:0x89
	if(__NFUN_119__(L, none))
	{
		List.AppendItem(L);		
	}
	else
	{
		L = UWindowDynamicTextRow(List.Append(RowClass));
	}
	L.Text = NewLine;
	L.WrapParent = none;
	L.bRowDirty = true;
	// End:0xF4
	if(__NFUN_123__(temp, ""))
	{
		AddText(temp);
	}
	return L;
	return;
}
