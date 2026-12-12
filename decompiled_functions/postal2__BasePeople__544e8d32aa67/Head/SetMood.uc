Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.SetMood'
function SetMood()
{
	local byte moodNew;

	Amount = __NFUN_246__(Amount, 0.0000000, 1.0000000);
	MyMood = moodNew;
	switch(moodNew)
	{
		// End:0x2E
		case 5:
		// End:0x42
		case 0:
			AnimBlendParams(1, 0.0000000);
			// End:0xED
			break;
		// End:0x47
		case 6:
		// End:0x4C
		case 7:
		// End:0x73
		case 1:
			AnimBlendParams(1, Amount);
			__NFUN_260__('sad', 1.0000000, 0.1000000, 1);
			// End:0xED
			break;
		// End:0x78
		case 4:
		// End:0x9F
		case 2:
			AnimBlendParams(1, Amount);
			__NFUN_260__('angry', 1.0000000, 0.1000000, 1);
			// End:0xED
			break;
		// End:0xC6
		case 3:
			AnimBlendParams(1, Amount);
			__NFUN_260__('barf', 1.0000000, 0.1000000, 1);
			// End:0xED
			break;
		// End:0xFFFF
		default:
			__NFUN_231__("SetMood(): Unrecognized mood!");
			// End:0xED
			break;
			break;
	}
	return;
}
