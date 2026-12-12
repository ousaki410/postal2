Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.DudeCheckHeadOffset'
function DudeCheckHeadOffset()
{
	local @NULL V;

	// End:0x7A
	if(__NFUN_119__(myHead, none))
	{
		// End:0x36
		if(__NFUN_119__(myHead.Mesh, ExpectedHeadMesh))
		{
			V.Y = ADJUST_RELATIVE_HEAD_Y_OLD;			
		}
		else
		{
			V.Y = ADJUST_RELATIVE_HEAD_Y;
		}
		V.X = ADJUST_RELATIVE_HEAD_X;
		V.Z = ADJUST_RELATIVE_HEAD_Z;
		myHead.SetRelativeLocation(V);
	}
	return;
}
