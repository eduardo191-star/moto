.class public Landroid/uwb/timesync/IBleLmpEventListener$Default;
.super Ljava/lang/Object;
.source "IBleLmpEventListener.java"

# interfaces
.implements Landroid/uwb/timesync/IBleLmpEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/IBleLmpEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 21
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V
    .registers 6
    .param p1, "address"    # [B
    .param p2, "timestamp"    # Landroid/uwb/timesync/BleTimestamp;
    .param p3, "direction"    # I
    .param p4, "events"    # I
    .param p5, "eventCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    return-void
.end method
