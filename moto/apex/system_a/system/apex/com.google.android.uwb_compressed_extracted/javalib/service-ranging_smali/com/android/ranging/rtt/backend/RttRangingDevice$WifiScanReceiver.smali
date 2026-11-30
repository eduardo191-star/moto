.class Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RttRangingDevice.java"


# instance fields
.field final synthetic this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;


# direct methods
.method private constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 2

    .line 524
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingDevice-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 527
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiScanReceiver: onReceive"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmExecutorService(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$mbuildResponderConfigAndStartRange(Lcom/android/ranging/rtt/backend/RttRangingDevice;Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method
