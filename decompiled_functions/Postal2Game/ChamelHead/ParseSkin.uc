Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChamelHead.ParseSkin'
static function ParseSkin()
{
	local string SkinName;

	SkinName = MyGetItemName(SkinName);
	// End:0x3D
	if(__NFUN_132__(__NFUN_123__(__NFUN_127__(SkinName, 3, 2), "__"), __NFUN_123__(__NFUN_127__(SkinName, 8, 2), "__")))
	{
		return false;
	}
	Digit = __NFUN_147__(__NFUN_237__(__NFUN_127__(SkinName, __NFUN_146__(5, 0), 1)), 48);
	// End:0x71
	if(__NFUN_132__(__NFUN_150__(Digit, 0), __NFUN_151__(Digit, 10)))
	{
		return false;
	}
	UniqueID = __NFUN_144__(Digit, 100);
	Digit = __NFUN_147__(__NFUN_237__(__NFUN_127__(SkinName, __NFUN_146__(5, 1), 1)), 48);
	// End:0xB4
	if(__NFUN_132__(__NFUN_150__(Digit, 0), __NFUN_151__(Digit, 10)))
	{
		return false;
	}
	UniqueID = __NFUN_146__(UniqueID, __NFUN_144__(Digit, 10));
	Digit = __NFUN_147__(__NFUN_237__(__NFUN_127__(SkinName, __NFUN_146__(5, 2), 1)), 48);
	// End:0xFF
	if(__NFUN_132__(__NFUN_150__(Digit, 0), __NFUN_151__(Digit, 10)))
	{
		return false;
	}
	UniqueID = __NFUN_146__(UniqueID, Digit);
	GenderStr = __NFUN_127__(SkinName, 0, 1);
	// End:0x138
	if(__NFUN_124__(GenderStr, "M"))
	{
		Gender = 1;		
	}
	else
	{
		// End:0x150
		if(__NFUN_124__(GenderStr, "F"))
		{
			Gender = 2;			
		}
		else
		{
			return false;
		}
	}
	RaceStr = __NFUN_127__(SkinName, 1, 1);
	switch(RaceStr)
	{
		// End:0x16E
		case "W":
		// End:0x17F
		case "w":
			Race = 1;
			// End:0x1F7
			break;
		// End:0x185
		case "B":
		// End:0x196
		case "b":
			Race = 2;
			// End:0x1F7
			break;
		// End:0x19C
		case "M":
		// End:0x1AD
		case "m":
			Race = 3;
			// End:0x1F7
			break;
		// End:0x1B3
		case "A":
		// End:0x1C4
		case "a":
			Race = 4;
			// End:0x1F7
			break;
		// End:0x1CA
		case "H":
		// End:0x1DB
		case "h":
			Race = 5;
			// End:0x1F7
			break;
		// End:0x1E1
		case "F":
		// End:0x1F2
		case "f":
			Race = 6;
			// End:0x1F7
			break;
		// End:0xFFFF
		default:
			return false;
			break;
	}
	BodyStr = __NFUN_127__(SkinName, 2, 1);
	// End:0x21F
	if(__NFUN_124__(BodyStr, "A"))
	{
		Body = 1;		
	}
	else
	{
		// End:0x237
		if(__NFUN_124__(BodyStr, "F"))
		{
			Body = 2;			
		}
		else
		{
			return false;
		}
	}
	MeshName = __NFUN_127__(SkinName, 10, 100);
	return true;
	return;
}
