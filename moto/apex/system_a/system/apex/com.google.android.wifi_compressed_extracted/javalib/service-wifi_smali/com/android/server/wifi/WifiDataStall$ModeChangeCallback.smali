.class Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;
.super Ljava/lang/Object;
.source "WifiDataStall.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDataStall;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiDataStall-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiDataStall;)V

    return-void
.end method

.method private update()V
    .registers 2

    .line 121
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiDataStall;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    .line 124
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiDataStall;

    if-eqz v0, :cond_12

    .line 122
    invoke-static {p0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$menablePhoneStateListener(Lcom/android/server/wifi/WifiDataStall;)V

    return-void

    .line 124
    :cond_12
    invoke-static {p0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$mdisablePhoneStateListener(Lcom/android/server/wifi/WifiDataStall;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 106
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;->update()V

    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 111
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;->update()V

    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 116
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;->update()V

    return-void
.end method
