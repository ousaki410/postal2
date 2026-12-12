Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWHeadDogController.EatHead.EndState'
function EndState()
{
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " end eat head, head "), string(HeadToEat)), " delete "), string(HeadToEat.bDeleteMe)));
	bHurtTarget = false;
	MyPawn.ChangeAnimation();
	// End:0x89
	if(__NFUN_130__(__NFUN_119__(MyBone, none), __NFUN_129__(MyBone.bDeleteMe)))
	{
		MyBone.__NFUN_279__();
	}
	MyBone = none;
	// End:0xBD
	if(__NFUN_130__(__NFUN_119__(HeadToEat, none), __NFUN_129__(HeadToEat.bDeleteMe)))
	{
		HeadToEat.__NFUN_279__();
	}
	HeadToEat = none;
	return;
}
