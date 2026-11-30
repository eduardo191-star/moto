.class public Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Default;
.super Ljava/lang/Object;
.source "IMtkRadioExDataResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;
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

    .line 50
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist dataConnectionAttachResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist dataConnectionDetachResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist enableDsdaIndicationResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist getDsdaStatusResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 46
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 42
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist resetAllConnectionsResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public blacklist resetMdDataRetryCountResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public blacklist setupDataCallResponseSlice(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "dcResponse"    # Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method
