.class public Landroid/uwb/timesync/ICccDkTimeSync$Default;
.super Ljava/lang/Object;
.source "ICccDkTimeSync.java"

# interfaces
.implements Landroid/uwb/timesync/ICccDkTimeSync;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/ICccDkTimeSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 34
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getApiVersion(Landroid/uwb/timesync/Version;Landroid/uwb/timesync/Version;Landroid/uwb/timesync/IVersionListener;)V
    .registers 4
    .param p1, "versionMin"    # Landroid/uwb/timesync/Version;
    .param p2, "versionMax"    # Landroid/uwb/timesync/Version;
    .param p3, "callback"    # Landroid/uwb/timesync/IVersionListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    return-void
.end method

.method public blacklist registerBleLmpEventListener([BLandroid/uwb/timesync/IBleLmpEventListener;)V
    .registers 3
    .param p1, "address"    # [B
    .param p2, "callback"    # Landroid/uwb/timesync/IBleLmpEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    return-void
.end method

.method public blacklist registerEventCallback([BLandroid/uwb/timesync/IEventCallback;)V
    .registers 3
    .param p1, "address"    # [B
    .param p2, "callback"    # Landroid/uwb/timesync/IEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    return-void
.end method

.method public blacklist unregisterEventCallback([B)V
    .registers 2
    .param p1, "address"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 31
    return-void
.end method
