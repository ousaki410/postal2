Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_ShootWeapon.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x1F
	if(__NFUN_114__(C.Pawn.Weapon, none))
	{
		return false;
	}
	// End:0x62
	if(__NFUN_132__(__NFUN_255__(AvoidTag, 'None'), __NFUN_255__(AvoidTag, 'None')))
	{
		// End:0x61
		foreach C.__NFUN_304__(Class'Engine.Actor', AvoidActor, AvoidTag)
		{
			// End:0x61
			break;			
		}		
	}
	StartTrace = __NFUN_215__(C.Pawn.Location, C.Pawn.EyePosition());
	// End:0xCD
	if(__NFUN_119__(C.ScriptedFocus, none))
	{
		EndTrace = C.ScriptedFocus.Location;		
	}
	else
	{
		EndTrace = __NFUN_215__(StartTrace, Vector(C.Pawn.GetViewRotation()));
	}
	enemyDir = Rotator(__NFUN_216__(EndTrace, StartTrace));
	Other = C.__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x21B
	if(__NFUN_119__(Other, none))
	{
		// End:0x179
		if(__NFUN_130__(__NFUN_130__(bAvoidsShootingPlayer, __NFUN_119__(Pawn(Other), none)), Pawn(Other).Controller.bIsPlayer))
		{
			return false;
		}
		// End:0x1DB
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bMustBeVisable, __NFUN_119__(Other, none)), __NFUN_119__(Other, C.ScriptedFocus)), __NFUN_129__(Other.__NFUN_303__('KActor'))), __NFUN_129__(Other.__NFUN_303__('Pawn'))))
		{
			return false;
		}
		// End:0x21B
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_255__(AvoidTag, 'None'), __NFUN_255__(AvoidTag, 'None')), __NFUN_119__(AvoidActor, none)), __NFUN_114__(Other, AvoidActor)))
		{
			return false;
		}
	}
	C.Pawn.Weapon.__NFUN_299__(enemyDir);
	// End:0x270
	if(bPrimaryFire)
	{
		C.Pawn.Weapon.Fire(1.0000000);		
	}
	else
	{
		C.Pawn.Weapon.AltFire(1.0000000);
	}
	return false;
	return;
}
