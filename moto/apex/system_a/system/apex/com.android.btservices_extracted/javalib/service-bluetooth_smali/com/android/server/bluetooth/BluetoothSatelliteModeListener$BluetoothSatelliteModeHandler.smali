.class Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;
.super Landroid/os/Handler;
.source "BluetoothSatelliteModeListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BluetoothSatelliteModeHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;->this$0:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    .line 82
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 87
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1f

    .line 88
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 91
    :cond_1f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;->this$0:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->handleSatelliteModeChange()V

    return-void
.end method
