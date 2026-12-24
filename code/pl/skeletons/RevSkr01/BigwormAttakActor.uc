// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr01.u
// Performing command: 'obj decompile RevSkr01.BigwormAttakActor'
class BigwormAttakActor extends Actor
	placeable
	hidecategories(Shadow);

function ();

defaultproperties
{
	AttakAnim1="Attak1"
	AttakAnim2="Attak2"
	Health=10
	wormsexplosion=Class'RevSkr01.WormExplosion'
	SandSplash=Class'RevSkr01.WormAttak'
	Attaksounds[0]=Sound'RevWormSo.Worm01'
	Attaksounds[1]=Sound'RevWormSo.Worm02'
	Attaksounds[2]=Sound'RevWormSo.Worm03'
	Attaksounds[3]=Sound'RevWormSo.Worm04'
	explodesounds[0]=Sound'WeaponSounds.flesh_explode'
	explodesounds[1]=Sound'WeaponSounds.flesh_explode'
	RemoteRole=2
	DrawType=2
	LifeSpan=3.0000000
	Mesh=SkeletalMesh'RevWormAnim.Ow7BigWorm'
	AmbientGlow=30
	SoundRadius=200.0000000
	SoundVolume=255
	CollisionRadius=0.0000000
	CollisionHeight=0.0000000
	bCollideActors=true
	bBlockActors=true
	bProjTarget=true
}
