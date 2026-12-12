Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.SayThisNumber'
function SayThisNumber()
{
	local int NumberToSay;

	switch(NumberToSay)
	{
		// End:0x50
		case 1:
			// End:0x32
			if(bPureNumbers)
			{
				return Say(myDialog.lNumbers_1, bImportant);				
			}
			else
			{
				return Say(myDialog.lNumbers_a, bImportant);
			}
			// End:0x563
			break;
		// End:0x73
		case 2:
			return Say(myDialog.lNumbers_2, bImportant);
			// End:0x563
			break;
		// End:0x96
		case 3:
			return Say(myDialog.lNumbers_3, bImportant);
			// End:0x563
			break;
		// End:0xB9
		case 4:
			return Say(myDialog.lNumbers_4, bImportant);
			// End:0x563
			break;
		// End:0xDC
		case 5:
			return Say(myDialog.lNumbers_5, bImportant);
			// End:0x563
			break;
		// End:0xFF
		case 6:
			return Say(myDialog.lNumbers_6, bImportant);
			// End:0x563
			break;
		// End:0x122
		case 7:
			return Say(myDialog.lNumbers_7, bImportant);
			// End:0x563
			break;
		// End:0x145
		case 8:
			return Say(myDialog.lNumbers_8, bImportant);
			// End:0x563
			break;
		// End:0x168
		case 9:
			return Say(myDialog.lNumbers_9, bImportant);
			// End:0x563
			break;
		// End:0x18B
		case 10:
			return Say(myDialog.lNumbers_10, bImportant);
			// End:0x563
			break;
		// End:0x1AE
		case 11:
			return Say(myDialog.lNumbers_11, bImportant);
			// End:0x563
			break;
		// End:0x1D1
		case 12:
			return Say(myDialog.lNumbers_12, bImportant);
			// End:0x563
			break;
		// End:0x1F4
		case 13:
			return Say(myDialog.lNumbers_13, bImportant);
			// End:0x563
			break;
		// End:0x217
		case 14:
			return Say(myDialog.lNumbers_14, bImportant);
			// End:0x563
			break;
		// End:0x23A
		case 15:
			return Say(myDialog.lNumbers_15, bImportant);
			// End:0x563
			break;
		// End:0x25D
		case 16:
			return Say(myDialog.lNumbers_16, bImportant);
			// End:0x563
			break;
		// End:0x280
		case 17:
			return Say(myDialog.lNumbers_17, bImportant);
			// End:0x563
			break;
		// End:0x2A3
		case 18:
			return Say(myDialog.lNumbers_18, bImportant);
			// End:0x563
			break;
		// End:0x2C6
		case 19:
			return Say(myDialog.lNumbers_19, bImportant);
			// End:0x563
			break;
		// End:0x2E9
		case 20:
			return Say(myDialog.lNumbers_20, bImportant);
			// End:0x563
			break;
		// End:0x30C
		case 30:
			return Say(myDialog.lNumbers_30, bImportant);
			// End:0x563
			break;
		// End:0x32F
		case 40:
			return Say(myDialog.lNumbers_40, bImportant);
			// End:0x563
			break;
		// End:0x352
		case 50:
			return Say(myDialog.lNumbers_50, bImportant);
			// End:0x563
			break;
		// End:0x375
		case 60:
			return Say(myDialog.lNumbers_60, bImportant);
			// End:0x563
			break;
		// End:0x398
		case 70:
			return Say(myDialog.lNumbers_70, bImportant);
			// End:0x563
			break;
		// End:0x3BB
		case 80:
			return Say(myDialog.lNumbers_80, bImportant);
			// End:0x563
			break;
		// End:0x3DE
		case 90:
			return Say(myDialog.lNumbers_90, bImportant);
			// End:0x563
			break;
		// End:0x401
		case 100:
			return Say(myDialog.lNumbers_100, bImportant);
			// End:0x563
			break;
		// End:0x424
		case 200:
			return Say(myDialog.lNumbers_200, bImportant);
			// End:0x563
			break;
		// End:0x44A
		case 300:
			return Say(myDialog.lNumbers_300, bImportant);
			// End:0x563
			break;
		// End:0x470
		case 400:
			return Say(myDialog.lNumbers_400, bImportant);
			// End:0x563
			break;
		// End:0x496
		case 500:
			return Say(myDialog.lNumbers_500, bImportant);
			// End:0x563
			break;
		// End:0x4BC
		case 600:
			return Say(myDialog.lNumbers_600, bImportant);
			// End:0x563
			break;
		// End:0x4E2
		case 700:
			return Say(myDialog.lNumbers_700, bImportant);
			// End:0x563
			break;
		// End:0x508
		case 800:
			return Say(myDialog.lNumbers_800, bImportant);
			// End:0x563
			break;
		// End:0x52E
		case 900:
			return Say(myDialog.lNumbers_900, bImportant);
			// End:0x563
			break;
		// End:0xFFFF
		default:
			__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " SayThisNumber(): Can't find "), string(NumberToSay)));
			// End:0x563
			break;
			break;
	}
	return 0.0000000;
	return;
}
