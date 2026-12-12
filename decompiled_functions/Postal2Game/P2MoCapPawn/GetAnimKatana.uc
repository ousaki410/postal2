Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimKatana'
simulated function GetAnimKatana()
{
	local name ReturnValue;

	rnd = __NFUN_167__(2);
	switch(rnd)
	{
		// End:0x1E
		case 0:
			return 'KatanaHit1';
			// End:0x2E
			break;
		// End:0x2B
		case 1:
			return 'KatanaHit3';
			// End:0x2E
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
