Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.StolenPoint.Init.BeginState'
function BeginState()
{
	local @NULL Other;

	__NFUN_231__(__NFUN_112__("stolen point instance-------------: ", string(self)));
	UseTagToNearestActor(LegalOwnerTag, Other, 1.0000000,, true);
	LegalOwner = P2Pawn(Other);
	// End:0xB1
	if(__NFUN_114__(LegalOwner, none))
	{
		__NFUN_231__(__NFUN_112__("ERROR: Legal Owner Tag must be set: No one owns this thing being stolen! ", string(self)));
	}
	__NFUN_231__(__NFUN_112__("my tag ", string(Tag)));
	__NFUN_231__(__NFUN_112__("concerned classes name ", string(InvClassToCheck.Name)));
	__NFUN_231__(__NFUN_112__("owner tag ", string(LegalOwnerTag)));
	__NFUN_231__(__NFUN_112__("owner actor ", string(LegalOwner)));
	return;
}
