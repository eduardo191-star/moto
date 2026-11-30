.class public Lmotorola/wrap/android/content/Intent_wrap;
.super Ljava/lang/Object;
.source "Intent_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMotoFlags(Landroid/content/Intent;I)Landroid/content/Intent;
    .registers 3
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "flags"    # I

    .line 77
    invoke-virtual {p0, p1}, Landroid/content/Intent;->addMotoFlags(I)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static getConstantInt_MOTO_FLAG_FORCE_NEW_TASK()I
    .registers 1

    .line 20
    const/4 v0, 0x4

    return v0
.end method

.method public static getMotoCallingUid(Landroid/content/Intent;)I
    .registers 2
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 45
    invoke-virtual {p0}, Landroid/content/Intent;->getMotoCallingUid()I

    move-result v0

    return v0
.end method

.method public static getMotoFlags(Landroid/content/Intent;)I
    .registers 2
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    invoke-virtual {p0}, Landroid/content/Intent;->getMotoFlags()I

    move-result v0

    return v0
.end method

.method public static getUpdateTimeForMotoScreenHelper(Landroid/content/Intent;)J
    .registers 3
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    invoke-virtual {p0}, Landroid/content/Intent;->getUpdateTimeForMotoScreenHelper()J

    move-result-wide v0

    return-wide v0
.end method

.method public static removeMotoFlags(Landroid/content/Intent;I)V
    .registers 2
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "flags"    # I

    .line 85
    invoke-virtual {p0, p1}, Landroid/content/Intent;->removeMotoFlags(I)V

    .line 86
    return-void
.end method

.method public static setMotoFlags(Landroid/content/Intent;I)Landroid/content/Intent;
    .registers 3
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "flags"    # I

    .line 69
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setMotoFlags(I)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static toStringIgnoreException(Landroid/content/Intent;)Ljava/lang/String;
    .registers 2
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 53
    invoke-virtual {p0}, Landroid/content/Intent;->toStringIgnoreException()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static updateTimeForMotoScreenHelper(Landroid/content/Intent;J)V
    .registers 3
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "time"    # J

    .line 37
    invoke-virtual {p0, p1, p2}, Landroid/content/Intent;->updateTimeForMotoScreenHelper(J)V

    .line 38
    return-void
.end method
