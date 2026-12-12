Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Wemitter.ApplyWindEffects'
function ApplyWindEffects()
{
	local @NULL WAcc;

	UseWAcc = ConvertWindAcc(WAcc);
	Num = 0;
	J0x18:

	// End:0x52 [Loop If]
	if(__NFUN_150__(Num, Emitters.Length))
	{
		RemoveOldAcc(Num, OldWindAcc);
		ApplyAcc(Num, UseWAcc);
		__NFUN_165__(Num);
		// [Loop Continue]
		goto J0x18;
	}
	OldWindAcc = UseWAcc;
	return;
}
