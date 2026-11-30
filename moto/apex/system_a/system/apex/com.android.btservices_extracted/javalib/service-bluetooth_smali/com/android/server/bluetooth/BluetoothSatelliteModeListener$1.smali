.class Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$1;
.super Landroid/database/ContentObserver;
.source "BluetoothSatelliteModeListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 76
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->-$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;)Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
