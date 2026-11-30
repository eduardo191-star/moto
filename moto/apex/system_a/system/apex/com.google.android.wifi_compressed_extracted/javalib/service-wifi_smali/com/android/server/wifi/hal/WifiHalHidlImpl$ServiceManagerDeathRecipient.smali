.class Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;
.super Ljava/lang/Object;
.source "WifiHalHidlImpl.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V
    .registers 2

    .line 332
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    return-void
.end method


# virtual methods
.method public serviceDied(J)V
    .registers 5

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IServiceManager died: cookie="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiHalHidlImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fputmServiceManager(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;)V

    return-void
.end method
