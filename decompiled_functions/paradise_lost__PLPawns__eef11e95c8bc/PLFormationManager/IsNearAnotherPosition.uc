Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLFormationManager.IsNearAnotherPosition'
function IsNearAnotherPosition()
{
	local @NULL Position;

	i = 0;
	J0x07:

	// End:0x47 [Loop If]
	if(__NFUN_150__(i, FormationOffsets.Length))
	{
		// End:0x3D
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Position, FormationOffsets[i])), __NFUN_171__(FormationRadius, float(2))))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
