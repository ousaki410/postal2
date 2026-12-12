Couldn't acquire array type for property tag 'MatSwaps' in Class'Postal2Game.P2GameInfo'.
PropertyTag value size error for 'Postal2Game.P2GameInfo.MatSwaps: Expected: 23, Actual: 1
class P2GameInfo extends FPSGameInfo
	config
	hidecategories(Shadow,Movement,Collision,Lighting,LightColor,Karma,Force,Shadow);

function ();

defaultproperties
{
	MainMenuURL="Startup"
	ChameleonClass=Class'Postal2Game.Chameleon'
	ChamelHeadClass=Class'Postal2Game.ChamelHead'
	FireDetail=10
	SmokeDetail=10
	BloodSpouts=1
	SplatDetail=10
	FluidDetail=5
	BodiesSliderMax=15
	bInventoryHints=true
	bGameplayHints=true
	GeneralFogEnd=16000
	GeneralFogStart=2400
	SniperFogEnd=16000
	SniperFogStart=2400
	SliderPawnGoal=30
	GameRefVal=32
	bShowTracers=true
	bEnableDismemberment=true
	bEnableExplosionDismemberment=true
	bEnableDismembermentPhysics=true
	MatSwaps=/* Array type was not detected. */
	bUseWeaponSelector=true
	DroppedPickupLifespan=30.0000000
	LimbsLifetimeMax=60.0000000
	bUseInventorySelector=true
	HUDType="Postal2Game.P2HUD"
	GameName="Postal2"
	PlayerControllerClassName="GameTypes.DudePlayer"
}
