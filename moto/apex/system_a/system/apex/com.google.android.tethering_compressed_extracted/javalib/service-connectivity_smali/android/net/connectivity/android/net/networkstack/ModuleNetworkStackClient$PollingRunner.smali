.class Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;
.super Ljava/lang/Object;
.source "ModuleNetworkStackClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PollingRunner"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;)V
    .registers 2

    .line 108
    iput-object p1, p0, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;->this$0:Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;-><init>(Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 114
    :goto_0
    iget-object v0, p0, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;->this$0:Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;

    invoke-static {v0}, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;->-$$Nest$mgetAliveNetworkStack(Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_19

    const-wide/16 v0, 0xc8

    .line 116
    :try_start_a
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_d} :catch_e

    goto :goto_0

    :catch_e
    move-exception v0

    .line 118
    invoke-static {}, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Interrupted while waiting for NetworkStack connector"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 123
    :cond_19
    iget-object p0, p0, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;->this$0:Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;

    invoke-static {v0}, Landroid/net/connectivity/android/net/INetworkStackConnector$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetworkStackConnector;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->onNetworkStackConnected(Landroid/net/connectivity/android/net/INetworkStackConnector;)V

    return-void
.end method
