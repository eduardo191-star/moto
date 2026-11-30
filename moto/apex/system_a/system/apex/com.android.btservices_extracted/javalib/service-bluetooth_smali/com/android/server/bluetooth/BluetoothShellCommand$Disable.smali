.class Lcom/android/server/bluetooth/BluetoothShellCommand$Disable;
.super Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;
.source "BluetoothShellCommand.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Disable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothShellCommand;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$Disable;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    const/4 p1, 0x0

    .line 89
    const-string v0, "disable"

    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;-><init>(ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public exec(Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 95
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$Disable;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$fgetmManagerService(Lcom/android/server/bluetooth/BluetoothShellCommand;)Lcom/android/server/bluetooth/BluetoothManagerService;

    move-result-object p0

    .line 94
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBinder()Landroid/bluetooth/IBluetoothManager$Stub;

    move-result-object p0

    .line 95
    invoke-static {}, Landroid/content/AttributionSource;->myAttributionSource()Landroid/content/AttributionSource;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/bluetooth/IBluetoothManager$Stub;->disable(Landroid/content/AttributionSource;Z)Z

    move-result p0

    if-eqz p0, :cond_17

    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    const/4 p0, -0x1

    :goto_18
    return p0
.end method

.method public onHelp(Ljava/io/PrintWriter;)V
    .registers 4

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 102
    const-string p0, "    Disable Bluetooth on this device."

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
