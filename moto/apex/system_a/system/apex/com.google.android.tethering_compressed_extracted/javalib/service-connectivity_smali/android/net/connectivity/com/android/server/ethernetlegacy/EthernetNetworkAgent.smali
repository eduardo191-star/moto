.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;
.super Landroid/net/NetworkAgent;
.source "EthernetNetworkAgent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;
    }
.end annotation


# instance fields
.field private final mCallbacks:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;)V
    .registers 18

    .line 48
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v7

    const-string v4, "EthernetNetworkAgent"

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move-object v6, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v1 .. v9}, Landroid/net/NetworkAgent;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;)V

    move-object/from16 p1, p7

    .line 49
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;->mCallbacks:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;

    return-void
.end method


# virtual methods
.method public getCallbacks()Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;
    .registers 1

    .line 63
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;->mCallbacks:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;

    return-object p0
.end method

.method public onNetworkUnwanted()V
    .registers 1

    .line 54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;->mCallbacks:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;->onNetworkUnwanted()V

    return-void
.end method

.method public sendLinkPropertiesImpl(Landroid/net/LinkProperties;)V
    .registers 2

    .line 59
    invoke-virtual {p0, p1}, Landroid/net/NetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    return-void
.end method
