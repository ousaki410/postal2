Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherWeapon.Notify_ShootLauncher'
function Notify_ShootLauncher()
{
	local @NULL StartTrace;

	// End:0x1F
	if(__NFUN_129__(Instigator.Controller.bIsPlayer))
	{
		return;
	}
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	ShootStyleChanger = 0;
	HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
	// End:0x1EC
	if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
	{
		// End:0x11D
		if(__NFUN_180__(__NFUN_173__(float(ColorCount), float(2)), float(0)))
		{
			SP = __NFUN_278__(Class'Inventory.BoxLauncherProjectile',,, StartTrace, AdjustedAim);			
		}
		else
		{
			SP = __NFUN_278__(Class'Inventory.BoxLauncherProjectile2',,, StartTrace, AdjustedAim);
		}
		// End:0x1EC
		if(__NFUN_119__(SP, none))
		{
			SP.Skins[0] = CurrentColor;
			P2AmmoInv(AmmoType).UseAmmoForShot(1.0000000);
			SP.SetupShot();
			SP.AddRelativeVelocity(__NFUN_214__(__NFUN_212__(__NFUN_226__(Instigator.Velocity), __NFUN_225__(Instigator.Velocity)), float(2)));
			SP.Launcher = self;
			// End:0x1E6
			if(__NFUN_119__(HitActor, none))
			{
				HitActor.Bump(SP);
			}
			SwapColors();
		}
	}
	return;
}
