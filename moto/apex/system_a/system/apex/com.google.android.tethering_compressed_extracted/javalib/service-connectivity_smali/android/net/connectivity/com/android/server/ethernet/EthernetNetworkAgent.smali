.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;
.super Landroid/net/NetworkAgent;
.source "EthernetNetworkAgent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;
    }
.end annotation


# static fields
.field private static final sHandlerThread:Landroid/os/HandlerThread;


# instance fields
.field private final mCallbacks:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "EthernetNetworkAgent-Thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;->sHandlerThread:Landroid/os/HandlerThread;

    .line 37
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;)V
    .registers 17

    .line 53
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;->sHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v7

    const-string v4, "EthernetNetworkAgent"

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    move-object v6, p3

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v1 .. v9}, Landroid/net/NetworkAgent;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;)V

    move-object/from16 p1, p6

    .line 55
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;->mCallbacks:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

    return-void
.end method


# virtual methods
.method public onNetworkUnwanted()V
    .registers 1

    .line 60
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;->mCallbacks:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;->onNetworkUnwanted()V

    return-void
.end method

.method public sendLinkPropertiesImpl(Landroid/net/LinkProperties;)V
    .registers 2

    .line 65
    invoke-virtual {p0, p1}, Landroid/net/NetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    return-void
.end method
