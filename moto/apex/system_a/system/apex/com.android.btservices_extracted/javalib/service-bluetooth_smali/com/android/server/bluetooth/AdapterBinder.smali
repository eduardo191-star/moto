.class public final Lcom/android/server/bluetooth/AdapterBinder;
.super Ljava/lang/Object;
.source "AdapterBinder.kt"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final adapterBinder:Landroid/bluetooth/IBluetooth;

.field private final createdAt:J


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 4

    const-string v0, "rawBinder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const-string v0, "AdapterBinder"

    iput-object v0, p0, Lcom/android/server/bluetooth/AdapterBinder;->TAG:Ljava/lang/String;

    .line 28
    invoke-static {p1}, Landroid/bluetooth/IBluetooth$Stub;->asInterface(Landroid/os/IBinder;)Landroid/bluetooth/IBluetooth;

    move-result-object p1

    const-string v0, "asInterface(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    .line 29
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/bluetooth/AdapterBinder;->createdAt:J

    return-void
.end method


# virtual methods
.method public final disable(Landroid/content/AttributionSource;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->disable(Landroid/content/AttributionSource;)Z

    return-void
.end method

.method public final enable(ZLandroid/content/AttributionSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1, p2}, Landroid/bluetooth/IBluetooth;->enable(ZLandroid/content/AttributionSource;)Z

    return-void
.end method

.method public final getAdapterBinder()Landroid/bluetooth/IBluetooth;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    return-object p0
.end method

.method public final getAddress(Landroid/content/AttributionSource;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->getAddress(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getCreatedAt()J
    .registers 3

    .line 29
    iget-wide v0, p0, Lcom/android/server/bluetooth/AdapterBinder;->createdAt:J

    return-wide v0
.end method

.method public final getName(Landroid/content/AttributionSource;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->getName(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getSupportedProfiles(Landroid/content/AttributionSource;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/AttributionSource;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->getSupportedProfiles(Landroid/content/AttributionSource;)J

    move-result-wide p0

    const/4 v1, 0x0

    :goto_11
    const/16 v2, 0x20

    if-ge v1, v2, :cond_29

    const/4 v2, 0x1

    shl-int/2addr v2, v1

    int-to-long v2, v2

    and-long/2addr v2, p0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_26

    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_29
    return-object v0
.end method

.method public final isMediaProfileConnected(Landroid/content/AttributionSource;)Z
    .registers 4

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    :try_start_5
    iget-object v0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {v0, p1}, Landroid/bluetooth/IBluetooth;->isMediaProfileConnected(Landroid/content/AttributionSource;)Z

    move-result p0
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p1

    .line 100
    sget-object v0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->TAG:Ljava/lang/String;

    const-string v1, "Error when calling isMediaProfileConnected"

    invoke-virtual {v0, p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public final registerCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1, p2}, Landroid/bluetooth/IBluetooth;->registerCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V

    return-void
.end method

.method public final setForegroundUserId(ILandroid/content/AttributionSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1, p2}, Landroid/bluetooth/IBluetooth;->setForegroundUserId(ILandroid/content/AttributionSource;)V

    return-void
.end method

.method public final startBrEdr(Landroid/content/AttributionSource;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->startBrEdr(Landroid/content/AttributionSource;)V

    return-void
.end method

.method public final stopBle(Landroid/content/AttributionSource;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->stopBle(Landroid/content/AttributionSource;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 32
    iget-object v0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-wide v1, p0, Lcom/android/server/bluetooth/AdapterBinder;->createdAt:J

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->timeToLog(J)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Binder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", createdAt="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final unregAllGattClient(Landroid/content/AttributionSource;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1}, Landroid/bluetooth/IBluetooth;->unregAllGattClient(Landroid/content/AttributionSource;)V

    return-void
.end method

.method public final unregisterCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    iget-object p0, p0, Lcom/android/server/bluetooth/AdapterBinder;->adapterBinder:Landroid/bluetooth/IBluetooth;

    invoke-interface {p0, p1, p2}, Landroid/bluetooth/IBluetooth;->unregisterCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V

    return-void
.end method
