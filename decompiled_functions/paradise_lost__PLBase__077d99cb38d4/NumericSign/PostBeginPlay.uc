Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.NumericSign.PostBeginPlay'
event PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x7E
	if(__NFUN_150__(DigitMaterials.Length, 10))
	{
		__NFUN_232__(__NFUN_168__(string(self), "NOT ALL DIGIT MATERIALS WERE DEFINED =========================================================="));		
	}
	else
	{
		// End:0xF2
		if(__NFUN_154__(DigitSkinIndex.Length, 0))
		{
			__NFUN_232__(__NFUN_168__(string(self), "NO DIGIT SKIN INDEXES DEFINED ================================================================="));
		}
	}
	UpdateBoard();
	return;
}
