.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    return-void
.end method


# virtual methods
.method public final onPullAtom(ILjava/util/List;)I
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    invoke-static {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->$r8$lambda$udHK-tDx5-1z2rjI8LQ1q50Ub2g(Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;ILjava/util/List;)I

    move-result p0

    return p0
.end method
