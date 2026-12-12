Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayTalkingGesture'
simulated function PlayTalkingGesture()
{
	local float userate;

	// End:0x0B
	if(bNoExtendedAnims)
	{
		return;
	}
	userand = __NFUN_167__(3);
	// End:0x25
	if(bNoExtendedAnims)
	{
		userand = 1;
	}
	switch(userand)
	{
		// End:0x3E
		case 0:
			useanim = 's_gesture1';
			// End:0x66
			break;
		// End:0x50
		case 1:
			useanim = 's_gesture2';
			// End:0x66
			break;
		// End:0x63
		case 2:
			useanim = 's_gesture3';
			// End:0x66
			break;
		// End:0xFFFF
		default:
			break;
	}
	__NFUN_259__(useanim, userate, 0.1000000);
	return;
}
