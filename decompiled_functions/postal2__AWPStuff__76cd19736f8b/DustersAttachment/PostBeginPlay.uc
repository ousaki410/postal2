Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.DustersAttachment.PostBeginPlay'
function PostBeginPlay()
{
	TwinDusters = __NFUN_278__(Class'AWPStuff.DustersSecondAttachment');
	Instigator.AttachToBone(TwinDusters, 'MALE01 L Hand');
	super(P2WeaponAttachment).PostBeginPlay();
	return;
}
