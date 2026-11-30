.class Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;
.super Ljava/lang/Object;
.source "WifiDataStall.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDataStall;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 2

    .line 129
    iput-object p1, p0, Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiDataStall-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiDataStall;)V

    return-void
.end method


# virtual methods
.method public onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    if-eqz p1, :cond_7

    .line 136
    iget-object p1, p0, Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$mreset(Lcom/android/server/wifi/WifiDataStall;)V

    :cond_7
    if-eqz p2, :cond_e

    .line 139
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$minit(Lcom/android/server/wifi/WifiDataStall;)V

    :cond_e
    return-void
.end method
