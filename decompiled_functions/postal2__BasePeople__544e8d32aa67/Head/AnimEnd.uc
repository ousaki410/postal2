Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.AnimEnd'
simulated event AnimEnd()
{
	local int Channel;

	switch(Channel)
	{
		// End:0x0E
		case 0:
			// End:0x98
			break;
		// End:0x27
		case 1:
			AnimBlendToAlpha(3, 0.0000000, 0.0000000);
			// End:0x98
			break;
		// End:0x41
		case 2:
			AnimBlendToAlpha(3, 0.0000000, 0.0000000);
			// End:0x98
			break;
		// End:0x5B
		case 4:
			AnimBlendToAlpha(4, 0.0000000, 0.1000000);
			// End:0x98
			break;
		// End:0x75
		case 3:
			AnimBlendToAlpha(3, 0.0000000, 0.0000000);
			// End:0x98
			break;
		// End:0xFFFF
		default:
			__NFUN_231__("Unexpected channel ended!");
			// End:0x98
			break;
			break;
	}
	return;
}
