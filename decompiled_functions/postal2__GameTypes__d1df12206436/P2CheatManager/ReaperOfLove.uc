Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.ReaperOfLove'
exec function ReaperOfLove()
{
	local @NULL scytheweap;

	// End:0x1C
	if(__NFUN_129__(RecordCheater("ReaperOfLove", true)))
	{
		return;
	}
	scytheweap = ScytheWeapon(P2Pawn(Outer.Pawn).CreateInventory("AWInventory.ScytheWeapon"));
	// End:0x8A
	if(__NFUN_119__(scytheweap, none))
	{
		scytheweap.bReaper = __NFUN_129__(scytheweap.bReaper);
	}
	return;
}
