.class Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;
.super Ljava/lang/Object;
.source "WifiAwareNativeManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)V
    .registers 2

    .line 294
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)V

    return-void
.end method


# virtual methods
.method public onDeath()V
    .registers 3

    .line 297
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 298
    const-string v0, "WifiAwareNativeManager"

    const-string v1, "Supplicant death handler called"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmSupplicantNanIface(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    return-void
.end method
