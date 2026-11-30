.class public final synthetic Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/policy/MotoAppLockController;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/policy/MotoAppLockController;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/policy/MotoAppLockController;

    iput p2, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/policy/MotoAppLockController;

    iget v1, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1}, Lcom/motorola/server/policy/MotoAppLockController;->$r8$lambda$ybfyta-IBhuOv9yN2hmTRZqiz1A(Lcom/motorola/server/policy/MotoAppLockController;I)V

    return-void
.end method
