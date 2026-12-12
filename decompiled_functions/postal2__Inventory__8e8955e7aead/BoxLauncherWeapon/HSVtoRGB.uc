Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherWeapon.HSVtoRGB'
function HSVtoRGB()
{
	local float H;

	i = int(__NFUN_171__(H, 6.0000000));
	f = __NFUN_175__(__NFUN_171__(H, float(6)), float(i));
	P = __NFUN_171__(V, __NFUN_175__(float(1), S));
	q = __NFUN_171__(V, __NFUN_175__(float(1), __NFUN_171__(f, S)));
	t = __NFUN_171__(V, __NFUN_175__(float(1), __NFUN_171__(__NFUN_175__(float(1), f), S)));
	switch(__NFUN_173__(float(i), float(6)))
	{
		// End:0xC1
		case 0.0000000:
			R = V;
			G = t;
			B = P;
			// End:0x1A0
			break;
		// End:0xED
		case 1.0000000:
			R = q;
			G = V;
			B = P;
			// End:0x1A0
			break;
		// End:0x119
		case 2.0000000:
			R = P;
			G = V;
			B = t;
			// End:0x1A0
			break;
		// End:0x145
		case 3.0000000:
			R = P;
			G = q;
			B = V;
			// End:0x1A0
			break;
		// End:0x171
		case 4.0000000:
			R = t;
			G = P;
			B = V;
			// End:0x1A0
			break;
		// End:0x19D
		case 5.0000000:
			R = V;
			G = P;
			B = q;
			// End:0x1A0
			break;
		// End:0xFFFF
		default:
			break;
	}
	rr = byte(__NFUN_171__(255.0000000, R));
	gg = byte(__NFUN_171__(255.0000000, G));
	BB = byte(__NFUN_171__(255.0000000, B));
	return;
}
