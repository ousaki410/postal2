Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SwitchToThisWeapon'
function SwitchToThisWeapon()
{
	local int GroupNum;

	bResult = super(P2Player).SwitchToThisWeapon(GroupNum, OffsetNum, bForceReady);
	// End:0x37
	if(__NFUN_119__(Pawn.PendingWeapon, none))
	{
		RegisterLastWeapon();
	}
	return bResult;
	return;
}
