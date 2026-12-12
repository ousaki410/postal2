Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.FireInYourHole'
exec function FireInYourHole()
{
	// End:0x1E
	if(__NFUN_129__(RecordCheater("FireInYourHole", true)))
	{
		return;
	}
	P2Player(Outer).bUseRocketCameras = __NFUN_129__(P2Player(Outer).bUseRocketCameras);
	P2Player(Outer).OldViewRotation = Outer.Rotation;
	return;
}
