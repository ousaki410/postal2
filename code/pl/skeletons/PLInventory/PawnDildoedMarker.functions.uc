// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PawnDildoedMarker.NotifyControllers

function NotifyControllers()
{
	local @NULL CheckP;

	// End:0x135
	foreach __NFUN_321__(Class'FPSGame.FPSPawn', CheckP, CollisionRadius)
	{
		personc = PersonController(CheckP.Controller);
		// End:0x81
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)))
		{
			personc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0x134
			continue;
		}
		animalc = AnimalController(CheckP.Controller);
		// End:0xED
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(animalc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)))
		{
			animalc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0x134
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0x134
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
		}		
	}	
	return;
}

// obj decompile PLInventory.PawnDildoedMarker.NotifyControllersStatic

static function NotifyControllersStatic()
{
	local @NULL UseLevel;

	// End:0x143
	foreach UseLevel.__NFUN_321__(Class'FPSGame.FPSPawn', CheckP, UseCollisionRadius, Loc)
	{
		personc = PersonController(CheckP.Controller);
		// End:0x8F
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)))
		{
			personc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0x142
			continue;
		}
		animalc = AnimalController(CheckP.Controller);
		// End:0xFB
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(animalc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)))
		{
			animalc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0x142
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0x142
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
		}		
	}	
	return;
}
