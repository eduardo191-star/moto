.class Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;
.super Landroid/database/ContentObserver;
.source "BluetoothAirplaneModeListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothNotificationManager;Lcom/android/bluetooth/flags/FeatureFlags;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;Landroid/os/Handler;)V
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

    .line 131
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .line 135
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$smisGlobalAirplaneModeOn(Landroid/content/Context;)Z

    move-result p1

    .line 136
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$fgetmIsAirplaneModeOn(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;)Z

    move-result v0

    if-ne v0, p1, :cond_36

    .line 137
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignore airplane mode change:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mIsAirplaneModeOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$fgetmIsAirplaneModeOn(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 143
    :cond_36
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$fputmIsAirplaneModeOn(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;Z)V

    .line 144
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;->this$0:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->-$$Nest$fgetmIsAirplaneModeOn(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->handleAirplaneModeChange(Z)V

    return-void
.end method
