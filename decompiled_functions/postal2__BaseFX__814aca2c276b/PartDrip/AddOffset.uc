Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.PartDrip.AddOffset'
function AddOffset()
{
	local @NULL noffset;

	i = 0;
	J0x07:

	// End:0x11D [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		__NFUN_184__(Emitters[i].StartLocationRange.X.Max, noffset.X);
		__NFUN_184__(Emitters[i].StartLocationRange.X.Min, noffset.X);
		__NFUN_184__(Emitters[i].StartLocationRange.Y.Max, noffset.Y);
		__NFUN_184__(Emitters[i].StartLocationRange.Y.Min, noffset.Y);
		__NFUN_184__(Emitters[i].StartLocationRange.Z.Max, noffset.Z);
		__NFUN_184__(Emitters[i].StartLocationRange.Z.Min, noffset.Z);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
