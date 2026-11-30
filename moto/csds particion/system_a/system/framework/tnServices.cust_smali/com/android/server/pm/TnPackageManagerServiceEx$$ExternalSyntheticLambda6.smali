.class public final synthetic Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/app/KeyguardManager$KeyguardLockedStateListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/pm/TnPackageManagerServiceEx;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    return-void
.end method


# virtual methods
.method public final onKeyguardLockedStateChanged(Z)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->$r8$lambda$by1edwsgrGTN92CqS5TiZdxCiuU(Lcom/android/server/pm/TnPackageManagerServiceEx;Z)V

    return-void
.end method
