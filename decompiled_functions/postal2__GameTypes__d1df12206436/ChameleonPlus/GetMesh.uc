Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ChameleonPlus.GetMesh'
static function GetMesh()
{
	local @NULL P;

	MyCham = P2GameInfo(P.Level.Game).myChameleon;
	ReturnMesh = super.GetMesh(P, MeshName);
	// End:0x59
	if(P.bNoChamelBoltons)
	{
		return ReturnMesh;
	}
	// End:0x6A
	if(__NFUN_129__(default.bUseExtendedBoltons))
	{
		return ReturnMesh;
	}
	i = 0;
	J0x71:

	// End:0x111 [Loop If]
	if(__NFUN_150__(i, default.VariantMesh.Length))
	{
		// End:0x107
		if(__NFUN_130__(__NFUN_114__(ReturnMesh, default.VariantMesh[i].OldMesh), __NFUN_132__(__NFUN_178__(MyCham.MyRand(), default.VariantMesh[i].SwapRate), default.bTestExtraMeshes)))
		{
			return default.VariantMesh[i].NewMesh[ChameleonPlus(MyCham).MyRandRange(0, __NFUN_147__(default.VariantMesh[i].NewMesh.Length, 1))];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x71;
	}
	return ReturnMesh;
	return;
}
