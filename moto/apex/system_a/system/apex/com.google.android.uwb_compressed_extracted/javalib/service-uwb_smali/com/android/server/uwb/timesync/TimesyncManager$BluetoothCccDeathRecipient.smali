.class Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccDeathRecipient;
.super Ljava/lang/Object;
.source "TimesyncManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/timesync/TimesyncManager;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/timesync/TimesyncManager;)V
    .registers 2

    .line 558
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccDeathRecipient;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccDeathRecipient;-><init>(Lcom/android/server/uwb/timesync/TimesyncManager;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 561
    invoke-static {}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothCcc service died."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccDeathRecipient;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fputmBtCccHal(Lcom/android/server/uwb/timesync/TimesyncManager;Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;)V

    return-void
.end method
