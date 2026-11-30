.class Lcom/mediatek/anr/AnrManagerNative$1;
.super Lcom/mediatek/anr/AnrManagerNative$Singleton;
.source "AnrManagerNative.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/anr/AnrManagerNative;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mediatek/anr/AnrManagerNative$Singleton<",
        "Lcom/mediatek/anr/IAnrManager;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Lcom/mediatek/anr/AnrManagerNative$Singleton;-><init>()V

    return-void
.end method


# virtual methods
.method protected blacklist create()Lcom/mediatek/anr/IAnrManager;
    .registers 5

    .line 109
    const/4 v0, 0x0

    .line 111
    .local v0, "binder":Landroid/os/IBinder;
    :try_start_1
    invoke-static {}, Lcom/mediatek/anr/AnrManagerNative;->-$$Nest$sfgetsGetService()Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "anrmanager"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_14

    move-object v0, v1

    goto :goto_15

    .line 112
    :catch_14
    move-exception v1

    :goto_15
    nop

    .line 114
    invoke-static {v0}, Lcom/mediatek/anr/AnrManagerNative;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/anr/IAnrManager;

    move-result-object v1

    return-object v1
.end method

.method protected bridge synthetic blacklist create()Ljava/lang/Object;
    .registers 2

    .line 107
    invoke-virtual {p0}, Lcom/mediatek/anr/AnrManagerNative$1;->create()Lcom/mediatek/anr/IAnrManager;

    move-result-object v0

    return-object v0
.end method
