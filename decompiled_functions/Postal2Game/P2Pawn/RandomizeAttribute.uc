Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.RandomizeAttribute'
function RandomizeAttribute()
{
	local float val;

	// End:0x7F
	if(__NFUN_130__(__NFUN_177__(val, Min), __NFUN_176__(val, Max)))
	{
		half = __NFUN_172__(randval, float(2));
		__NFUN_184__(val, __NFUN_175__(__NFUN_171__(randval, __NFUN_195__()), half));
		// End:0x65
		if(__NFUN_176__(val, Min))
		{
			val = Min;			
		}
		else
		{
			// End:0x7F
			if(__NFUN_177__(val, Max))
			{
				val = Max;
			}
		}
	}
	return;
}
