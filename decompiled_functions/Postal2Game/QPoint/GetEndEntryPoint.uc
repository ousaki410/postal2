Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.GetEndEntryPoint'
function GetEndEntryPoint()
{
	local @NULL lambc;

	LastBeforeMe = FindLastInLine(Other);
	// End:0x128
	if(__NFUN_119__(LastBeforeMe, none))
	{
		lastpoint = ProjectPointOntoQLine(LastBeforeMe.Location);
		// End:0x58
		if(__NFUN_119__(lambc, none))
		{
			userad = lambc.PersonalSpace;			
		}
		else
		{
			userad = __NFUN_171__(3.0000000, LastBeforeMe.CollisionRadius);
		}
		perc = PersonController(lambc);
		// End:0x10C
		if(__NFUN_130__(bActive, __NFUN_132__(__NFUN_176__(__NFUN_195__(), CutterFrequency), __NFUN_130__(__NFUN_119__(perc, none), __NFUN_154__(int(perc.QLineStatus), int(perc.1))))))
		{
			lastpoint = __NFUN_215__(Location, __NFUN_213__(userad, LineDirection));
			// End:0x109
			if(__NFUN_119__(perc, none))
			{
				perc.QLineStatus = perc.1;
			}			
		}
		else
		{
			lastpoint = __NFUN_215__(lastpoint, __NFUN_213__(userad, LineDirection));
		}		
	}
	else
	{
		lastpoint = ProjectPointOntoQLine(Other.Location);
	}
	return lastpoint;
	return;
}
