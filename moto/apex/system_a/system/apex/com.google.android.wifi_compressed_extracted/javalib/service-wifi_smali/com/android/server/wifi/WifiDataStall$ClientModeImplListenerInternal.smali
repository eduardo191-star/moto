.class Lcom/android/server/wifi/WifiDataStall$ClientModeImplListenerInternal;
.super Ljava/lang/Object;
.source "WifiDataStall.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDataStall;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/android/server/wifi/WifiDataStall$ClientModeImplListenerInternal;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiDataStall-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDataStall$ClientModeImplListenerInternal;-><init>(Lcom/android/server/wifi/WifiDataStall;)V

    return-void
.end method


# virtual methods
.method public onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 147
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p1, v0, :cond_d

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall$ClientModeImplListenerInternal;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$mreset(Lcom/android/server/wifi/WifiDataStall;)V

    :cond_d
    return-void
.end method
