Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PatOutFire.CheckHandsReady'
function CheckHandsReady()
{
	local byte StateChange;

	p2weap = P2Weapon(MyPawn.Weapon);
	// End:0x5D
	if(__NFUN_132__(__NFUN_155__(int(p2weap.ViolenceRank), 0), __NFUN_129__(p2weap.IsIdle())))
	{
		StateChange = 1;
		GotoStateSave('PatOutFire', 'WaitForWeapon');
	}
	return;
}
