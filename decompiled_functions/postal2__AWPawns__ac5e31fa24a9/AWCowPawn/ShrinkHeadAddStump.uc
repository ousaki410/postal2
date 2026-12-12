Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.ShrinkHeadAddStump'
function ShrinkHeadAddStump()
{
	local @NULL usec;

	MyNeckStump = __NFUN_278__(NeckStumpClass, self,, usec.Origin);
	AttachToBone(MyNeckStump, 'Bip01 Neck');
	MyNeckStump.SetupStump(Skins[0], AmbientGlow, bExploded);
	SetBoneScale(0, 0.0000000, 'Bip01 Head');
	return;
}
