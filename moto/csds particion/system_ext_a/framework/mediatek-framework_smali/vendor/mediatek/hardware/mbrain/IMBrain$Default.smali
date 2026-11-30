.class public Lvendor/mediatek/hardware/mbrain/IMBrain$Default;
.super Ljava/lang/Object;
.source "IMBrain.java"

# interfaces
.implements Lvendor/mediatek/hardware/mbrain/IMBrain;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mbrain/IMBrain;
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
.method public blacklist GetRegisterToken(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;)I
    .registers 3
    .param p1, "registerData"    # Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 41
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist IsMBrainSupport()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    .registers 4
    .param p1, "event"    # B
    .param p2, "inputData"    # Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist NotifyExt(ILvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    .registers 4
    .param p1, "extID"    # I
    .param p2, "inputData"    # Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist RegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .registers 4
    .param p1, "type"    # B
    .param p2, "callback"    # Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist RegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .registers 4
    .param p1, "configData"    # Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    .param p2, "callback"    # Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist UnRegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .registers 4
    .param p1, "type"    # B
    .param p2, "callback"    # Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist UnRegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    .registers 4
    .param p1, "configData"    # Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    .param p2, "callback"    # Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 49
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 61
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 57
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 53
    const/4 v0, 0x0

    return v0
.end method
