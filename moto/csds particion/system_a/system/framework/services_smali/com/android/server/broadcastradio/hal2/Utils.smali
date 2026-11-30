.class Lcom/android/server/broadcastradio/hal2/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException;,
        Lcom/android/server/broadcastradio/hal2/Utils$VoidFuncThrowingRemoteException;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BcRadio2Srv.utils"


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Utils class is noninstantiable"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static getBand(I)Lcom/android/server/broadcastradio/hal2/FrequencyBand;
    .registers 2
    .param p0, "freq"    # I

    .line 40
    const/16 v0, 0x1e

    if-ge p0, v0, :cond_7

    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->UNKNOWN:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0

    .line 41
    :cond_7
    const/16 v0, 0x1f4

    if-ge p0, v0, :cond_e

    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->AM_LW:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0

    .line 42
    :cond_e
    const/16 v0, 0x6a9

    if-ge p0, v0, :cond_15

    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->AM_MW:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0

    .line 43
    :cond_15
    const/16 v0, 0x7530

    if-ge p0, v0, :cond_1c

    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->AM_SW:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0

    .line 44
    :cond_1c
    const v0, 0xea60

    if-ge p0, v0, :cond_24

    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->UNKNOWN:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0

    .line 45
    :cond_24
    const v0, 0x1adb0

    if-ge p0, v0, :cond_2c

    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->FM:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0

    .line 46
    :cond_2c
    sget-object v0, Lcom/android/server/broadcastradio/hal2/FrequencyBand;->UNKNOWN:Lcom/android/server/broadcastradio/hal2/FrequencyBand;

    return-object v0
.end method

.method static maybeRethrow(Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException;)Ljava/lang/Object;
    .registers 3
    .param p0    # Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 55
    .local p0, "r":Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException;, "Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException<TT;>;"
    :try_start_0
    invoke-interface {p0}, Lcom/android/server/broadcastradio/hal2/Utils$FuncThrowingRemoteException;->exec()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 56
    :catch_5
    move-exception v0

    .line 57
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 58
    const/4 v1, 0x0

    return-object v1
.end method

.method static maybeRethrow(Lcom/android/server/broadcastradio/hal2/Utils$VoidFuncThrowingRemoteException;)V
    .registers 2
    .param p0, "r"    # Lcom/android/server/broadcastradio/hal2/Utils$VoidFuncThrowingRemoteException;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 68
    :try_start_0
    invoke-interface {p0}, Lcom/android/server/broadcastradio/hal2/Utils$VoidFuncThrowingRemoteException;->exec()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    .line 71
    goto :goto_8

    .line 69
    :catch_4
    move-exception v0

    .line 70
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 72
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_8
    return-void
.end method
