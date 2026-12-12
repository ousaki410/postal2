Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.Landed'
event Landed()
{
	local @NULL HitNormal;

	super.Landed(HitNormal);
	HandleBounceEffects(HitNormal);
	// End:0x45
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Instigator), none), P2Pawn(Instigator).bPlayer))
	{
		CallDog();
	}
	// End:0xA0
	if(__NFUN_130__(__NFUN_119__(DesireMarkerClass, none), __NFUN_129__(bRanomDrop)))
	{
		// End:0x8F
		if(__NFUN_114__(DesireMarker, none))
		{
			DesireMarker = __NFUN_278__(DesireMarkerClass, self,, Location);
			DesireMarker.NotifyAndCount();			
		}
		else
		{
			DesireMarker.__NFUN_267__(Location);
		}
	}
	__NFUN_3970__(0);
	P2GameInfo(Level.Game).NotifyPickupDropped(self);
	return;
}
