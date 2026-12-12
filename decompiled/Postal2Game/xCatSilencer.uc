class xCatSilencer extends Actor
	placeable
	hidecategories(Shadow);

function ();

defaultproperties
{
	MyAnims=MeshAnimation'Nicks_CatSilencer.nicks_cat_silencer_anim'
	IdleAnim="idle_mg"
	RemoteRole=0
	DrawType=2
	Mesh=SkeletalMesh'Nicks_CatSilencer.Nicks_CatSilencer'
	bBlockZeroExtentTraces=false
	bBlockNonZeroExtentTraces=false
}
