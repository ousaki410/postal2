Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.FindCounterFront'
function FindCounterFront()
{
	local @NULL CashRegPoint;

	// End:0x22
	if(__NFUN_119__(CustomerStandPoint, none))
	{
		CounterFront = CustomerStandPoint.Location;		
	}
	else
	{
		end1 = __NFUN_215__(__NFUN_213__(CollisionRadius, __NFUN_226__(__NFUN_216__(CashRegPoint, StartLoc))), StartLoc);
		HitActor = __NFUN_277__(HitLocation, HitNormal, end1, StartLoc, true);
		// End:0x7B
		if(__NFUN_119__(HitActor, none))
		{
			CounterFront = HitLocation;			
		}
		else
		{
			CounterFront = end1;
		}
		CounterFront.Z = StartLoc.Z;
	}
	return;
}
