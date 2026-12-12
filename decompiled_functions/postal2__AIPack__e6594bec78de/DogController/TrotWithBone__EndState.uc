Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.TrotWithBone.EndState'
function EndState()
{
	local @NULL UseLoc;

	super.EndState();
	// End:0x2C3
	if(__NFUN_119__(MyBone, none))
	{
		UseLoc = MyBone.Location;
		MyBone.__NFUN_279__();
		MyBone = none;
		DroppedBone = PreviousActor;
		newVel.Z = -200.0000000;
		// End:0x93
		if(__NFUN_119__(PeoplePart(DroppedBone), none))
		{
			PeoplePart(DroppedBone).GiveMomentum(newVel);
			DroppedBone.SetDrawScale(1.0000000);			
		}
		else
		{
			DroppedBone.bHidden = false;
			DroppedBone.bStasis = false;
			DroppedBone.Instigator = MyPawn;
			DroppedBone.__NFUN_3970__(2);
			DroppedBone.Velocity = newVel;
		}
		bWorked = DroppedBone.__NFUN_267__(UseLoc);
		// End:0x1FF
		if(__NFUN_132__(__NFUN_129__(bWorked), __NFUN_177__(__NFUN_225__(__NFUN_216__(DroppedBone.Location, MyPawn.Location)), __NFUN_174__(float(70), MyPawn.CollisionRadius))))
		{
			// End:0x174
			if(__NFUN_130__(__NFUN_119__(ProspectiveHero, none), __NFUN_119__(Pickup(DroppedBone), none)))
			{
				UseActor = ProspectiveHero;				
			}
			else
			{
				UseActor = MyPawn;
			}
			// End:0x1FF
			if(__NFUN_129__(DroppedBone.__NFUN_267__(UseActor.Location)))
			{
				__NFUN_231__(__NFUN_112__(string(self), " PUTTING THE DROPPED THING BACK didn't work----------------------!!!!!!!!!!!!!!!!!!!!!!!"));
			}
		}
		// End:0x2A8
		if(__NFUN_114__(PeoplePart(DroppedBone), none))
		{
			DroppedBone.bBlockZeroExtentTraces = DroppedBone.default.bBlockZeroExtentTraces;
			DroppedBone.bBlockNonZeroExtentTraces = DroppedBone.default.bBlockNonZeroExtentTraces;
			DroppedBone.bCollideWorld = DroppedBone.default.bCollideWorld;
			DroppedBone.__NFUN_262__(DroppedBone.default.bCollideActors, DroppedBone.default.bBlockActors, DroppedBone.default.bBlockPlayers);			
		}
		else
		{
			PeoplePart(DroppedBone).SetupAfterDetach();
		}
		PreviousActor = none;
	}
	return;
}
