Couldn't acquire array type for property tag 'ClassicIcons' in Class'Postal2Game.P2AmmoInv'.
PropertyTag value size error for 'Postal2Game.P2AmmoInv.ClassicIcons: Expected: 45, Actual: 1
class P2AmmoInv extends Ammunition
	abstract
	hidecategories(Shadow);

function ();

defaultproperties
{
	bShowAmmoOnHud=true
	AmmoCountPerShot=1
	bReadyForUse=true
	TooMuchAmmoHint="You're already at full ammo."
	ClassicIcons=/* Array type was not detected. */
	bStasis=true
	TransientSoundRadius=100.0000000
}
