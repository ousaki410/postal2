Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLFormationManager.CalculateFormationOffsets'
function CalculateFormationOffsets()
{
	local int i;

	// End:0x4A
	if(__NFUN_152__(PreCalFormationOffsets, 0))
	{
		__NFUN_231__("ERROR: Cannot calculate 0 or negative formation positions");
		return;
	}
	J0x4A:

	// End:0xE7 [Loop If]
	if(__NFUN_150__(FormationOffsets.Length, PreCalFormationOffsets))
	{
		i = 0;
		J0x61:

		// End:0xDD [Loop If]
		if(__NFUN_150__(i, PreCalRadials))
		{
			TraceRot.Yaw = int(__NFUN_171__(65536.0000000, __NFUN_172__(float(i), float(PreCalRadials))));
			FormationOffset = __NFUN_212__(Vector(TraceRot), __NFUN_174__(MinFormationRadius, __NFUN_171__(FormationRadius, float(Row))));
			// End:0xD3
			if(__NFUN_129__(IsNearAnotherPosition(FormationOffset)))
			{
				AddFormationOffset(FormationOffset);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x61;
		}
		__NFUN_165__(Row);
		// [Loop Continue]
		goto J0x4A;
	}
	return;
}
