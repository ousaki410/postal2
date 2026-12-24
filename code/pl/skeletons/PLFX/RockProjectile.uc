// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u
// Performing command: 'obj decompile PLFX.RockProjectile'
class RockProjectile extends P2Projectile
	hidecategories(Shadow);

state Dying
{
}

defaultproperties
{
	RandomRocks=/* Array type was not detected. */
	ShrinkRate=1.0000000
	MinSpeedForBounce=200.0000000
	VelDampen=0.1000000
	RotDampen=0.1000000
	speed=3000.0000000
	MaxSpeed=6000.0000000
	TossZ=1500.0000000
	Damage=45.0000000
	MyDamageType=Class'BaseFX.P2Damage'
	DrawType=8
	Acceleration=(X=0.0000000,Y=0.0000000,Z=-6000.0000000)
	StaticMesh=StaticMesh'MrD_PL_Mesh.FX.Rock02'
	bBounce=true
	bFixedRotationDir=true
	RotationRate=(Pitch=0,Yaw=50000,Roll=0)
}
