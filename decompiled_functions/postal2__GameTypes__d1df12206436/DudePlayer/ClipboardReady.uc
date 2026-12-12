Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.ClipboardReady'
function ClipboardReady()
{
	local bool ReturnValue;

	// End:0x78
	if(__NFUN_130__(__NFUN_119__(ClipboardWeapon(MyPawn.Weapon), none), __NFUN_132__(__NFUN_132__(MyPawn.Weapon.__NFUN_281__('NormalFire'), MyPawn.Weapon.__NFUN_281__('Idle')), MyPawn.Weapon.__NFUN_281__('WaitForResponse'))))
	{
		return true;
	}
	return false;
	return;
}
