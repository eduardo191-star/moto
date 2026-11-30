.class public final synthetic Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;II)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$0:I

    iput-object p2, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$2:I

    iput p4, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget v0, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$0:I

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$2:I

    iget v3, p0, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;->f$3:I

    invoke-static {v0, v1, v2, v3}, Lcom/motorola/server/policy/MotoAppLockController;->$r8$lambda$zJmlsmCzlFmU5j2urxDk4fV8_sE(ILjava/lang/String;II)V

    return-void
.end method
