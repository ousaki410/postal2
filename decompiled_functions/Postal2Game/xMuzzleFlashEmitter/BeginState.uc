Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xMuzzleFlashEmitter.DynamicLight.BeginState'
simulated function BeginState()
{
	TickCount = 0;
	LightBrightness = RandRange(100.0000000, 200.0000000);
	LightRadius = RandRange(10.0000000, 20.0000000);
	LightType = FlashLightType;
	// End:0x79
	if(__NFUN_119__(P2Weapon(Instigator.Weapon), none))
	{
		P2Weapon(Instigator.Weapon).SetupWeaponGlow(FlashAmbientGlow);
	}
	return;
}
