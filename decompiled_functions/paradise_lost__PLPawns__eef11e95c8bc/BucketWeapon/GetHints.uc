Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.GetHints'
function GetHints()
{
	local string str1;

	switch(HintStatus)
	{
		// End:0x29
		case 0:
			return super(P2Weapon).GetHints(str1, str2, str3, InfiniteHintTime);
			// End:0x98
			break;
		// End:0x53
		case 1:
			str1 = HudHint_GetCloser1;
			str2 = HudHint_GetCloser2;
			str3 = HudHint_GetCloser3;
			return true;
			// End:0x98
			break;
		// End:0x73
		case 2:
			str1 = HudHint_NoMilk1;
			str2 = HudHint_NoMilk2;
			return true;
			// End:0x98
			break;
		// End:0x93
		case 3:
			str1 = HudHint_StopWalking1;
			str2 = HudHint_StopWalking2;
			return true;
			// End:0x98
			break;
		// End:0xFFFF
		default:
			return false;
			break;
	}
	return;
}
