.class Lcom/android/server/bluetooth/BluetoothShellCommand$Enable;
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
    name = "Enable"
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

    .line 70
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$Enable;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    const/4 p1, 0x0

    .line 71
    const-string v0, "enable"

    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;-><init>(ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public exec(Ljava/lang/String;)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$Enable;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$fgetmManagerService(Lcom/android/server/bluetooth/BluetoothShellCommand;)Lcom/android/server/bluetooth/BluetoothManagerService;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBinder()Landroid/bluetooth/IBluetoothManager$Stub;

    move-result-object p0

    invoke-static {}, Landroid/content/AttributionSource;->myAttributionSource()Landroid/content/AttributionSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/bluetooth/IBluetoothManager$Stub;->enable(Landroid/content/AttributionSource;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x0

    goto :goto_17

    :cond_16
    const/4 p0, -0x1

    :goto_17
    return p0
.end method

.method public onHelp(Ljava/io/PrintWriter;)V
    .registers 4

    .line 81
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

    .line 82
    const-string p0, "    Enable Bluetooth on this device."

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
