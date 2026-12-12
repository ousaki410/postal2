Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailPoint.ApplyWindEffects'
function ApplyWindEffects()
{
	local @NULL NewAcc;

	__NFUN_222__(NewAcc, float(32));
	__NFUN_222__(OldAcc, float(32));
	i = 0;
	J0x1D:

	// End:0x4B [Loop If]
	if(__NFUN_150__(i, 2))
	{
		__NFUN_224__(MainAcc, OldAcc);
		__NFUN_223__(MainAcc, NewAcc);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1D;
	}
	super(Wemitter).ApplyWindEffects(NewAcc, OldAcc);
	return;
}
