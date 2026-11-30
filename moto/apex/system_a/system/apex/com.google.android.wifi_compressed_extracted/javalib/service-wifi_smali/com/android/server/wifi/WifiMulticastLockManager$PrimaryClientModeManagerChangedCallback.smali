.class Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;
.super Ljava/lang/Object;
.source "WifiMulticastLockManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiMulticastLockManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiMulticastLockManager;)V
    .registers 2

    .line 380
    iput-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiMulticastLockManager;Lcom/android/server/wifi/WifiMulticastLockManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;-><init>(Lcom/android/server/wifi/WifiMulticastLockManager;)V

    return-void
.end method


# virtual methods
.method public onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    if-eqz p1, :cond_9

    .line 389
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;

    move-result-object p1

    .line 390
    invoke-interface {p1}, Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;->startFilteringMulticastPackets()V

    :cond_9
    if-eqz p2, :cond_1a

    .line 392
    iget-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    .line 393
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->isMulticastEnabled()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 395
    invoke-virtual {p2}, Lcom/android/server/wifi/ConcreteClientModeManager;->getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;

    move-result-object p1

    .line 396
    invoke-interface {p1}, Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;->stopFilteringMulticastPackets()V

    .line 398
    :cond_1a
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-static {p0, p2}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$fputmPrimaryClientModeManager(Lcom/android/server/wifi/WifiMulticastLockManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method
