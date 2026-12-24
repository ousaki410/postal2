// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u
// Performing command: 'obj decompile PLFX.MonsterBitchRockProjectile'
class MonsterBitchRockProjectile extends P2Projectile
	hidecategories(Shadow);

state ShrinkAndDie
{
}

defaultproperties
{
	WaitToDieTime=20.0000000
	ShrinkAndDieTime=5.0000000
	bArmed=true
	MinSpeedForBounce=200.0000000
	VelDampen=0.3000000
	RotDampen=0.4500000
	speed=2000.0000000
	Damage=100.0000000
	MyDamageType=Class'BaseFX.BludgeonDamage'
	DrawType=8
	Acceleration=(X=0.0000000,Y=0.0000000,Z=-500.0000000)
	StaticMesh=StaticMesh'MrD_PL_Mesh.FX.RoundRock'
	DrawScale=0.3500000
	Skins=/* Array type was not detected. */
	CollisionRadius=250.0000000
	CollisionHeight=180.0000000
	bBlockActors=true
	bBlockPlayers=true
	bBounce=true
}
