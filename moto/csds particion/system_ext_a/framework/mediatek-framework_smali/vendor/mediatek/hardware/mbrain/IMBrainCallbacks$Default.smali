.class public Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Default;
.super Ljava/lang/Object;
.source "IMBrainCallbacks.java"

# interfaces
.implements Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 41
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getDataFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;)Z
    .registers 3
    .param p1, "callbackData"    # Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 37
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getMessgeFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)Z
    .registers 3
    .param p1, "commData"    # Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist notifyToClient(Ljava/lang/String;)Z
    .registers 3
    .param p1, "notifyData"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    const/4 v0, 0x0

    return v0
.end method
