Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyFlamethrowerStart'
function NotifyFlamethrowerStart()
{
	// End:0x22
	if(__NFUN_132__(__NFUN_254__(MouthBone, 'None'), __NFUN_254__(MouthBone, 'None')))
	{
		return;
	}
	// End:0x43
	if(__NFUN_119__(FlamethrowerEmitterClass, none))
	{
		FlamethrowerEmitter = __NFUN_278__(FlamethrowerEmitterClass,,, GetMouthLocation());
	}
	// End:0x8F
	if(__NFUN_119__(FlamethrowerEmitter, none))
	{
		Pawn.AttachToBone(FlamethrowerEmitter, MouthBone);
		FlamethrowerEmitter.SetRelativeLocation(FlamethrowerRelativeLocation);
		FlamethrowerEmitter.SetRelativeRotation(FlamethrowerRelativeRotation);
	}
	return;
}
