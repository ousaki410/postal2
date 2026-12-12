Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.MoveToGunRack.Timer'
function Timer()
{
	// End:0x2C
	if(__NFUN_130__(HasReachedPistolRack(), __NFUN_119__(LabMonkey, none)))
	{
		LabMonkey.EquipPistol();
		__NFUN_113__('Idle');
	}
	return;
}
