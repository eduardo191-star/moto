.class Landroid/bluetooth/BluetoothAdapter$11;
.super Landroid/bluetooth/IBluetoothQualityReportReadyCallback$Stub;
.source "BluetoothAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/bluetooth/BluetoothAdapter;


# direct methods
.method constructor blacklist <init>(Landroid/bluetooth/BluetoothAdapter;)V
    .registers 2
    .param p1, "this$0"    # Landroid/bluetooth/BluetoothAdapter;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5391
    iput-object p1, p0, Landroid/bluetooth/BluetoothAdapter$11;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-direct {p0}, Landroid/bluetooth/IBluetoothQualityReportReadyCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onBluetoothQualityReportReady$0(Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothQualityReport;I)V
    .registers 4
    .param p0, "callback"    # Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "bluetoothQualityReport"    # Landroid/bluetooth/BluetoothQualityReport;
    .param p3, "status"    # I

    .line 5405
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;->onBluetoothQualityReportReady(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothQualityReport;I)V

    return-void
.end method


# virtual methods
.method public blacklist onBluetoothQualityReportReady(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothQualityReport;I)V
    .registers 9
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "bluetoothQualityReport"    # Landroid/bluetooth/BluetoothQualityReport;
    .param p3, "status"    # I

    .line 5399
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$11;->this$0:Landroid/bluetooth/BluetoothAdapter;

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->-$$Nest$fgetmBluetoothQualityReportReadyCallbackExecutorMap(Landroid/bluetooth/BluetoothAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 5400
    .local v1, "callbackExecutorEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;Ljava/util/concurrent/Executor;>;"
    nop

    .line 5401
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;

    .line 5402
    .local v2, "callback":Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Executor;

    .line 5403
    .local v3, "executor":Ljava/util/concurrent/Executor;
    new-instance v4, Landroid/bluetooth/BluetoothAdapter$11$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, p1, p2, p3}, Landroid/bluetooth/BluetoothAdapter$11$$ExternalSyntheticLambda0;-><init>(Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothQualityReport;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 5407
    .end local v1    # "callbackExecutorEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;Ljava/util/concurrent/Executor;>;"
    .end local v2    # "callback":Landroid/bluetooth/BluetoothAdapter$BluetoothQualityReportReadyCallback;
    .end local v3    # "executor":Ljava/util/concurrent/Executor;
    goto :goto_e

    .line 5408
    :cond_30
    return-void
.end method
