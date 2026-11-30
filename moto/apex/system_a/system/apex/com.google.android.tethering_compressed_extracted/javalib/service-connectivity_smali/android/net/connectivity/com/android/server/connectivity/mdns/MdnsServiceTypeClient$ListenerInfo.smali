.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListenerInfo"
.end annotation


# instance fields
.field final discoveredServiceNames:Ljava/util/Set;

.field mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

.field final searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;Ljava/lang/String;)V
    .registers 6

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 228
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    if-nez p2, :cond_c

    .line 230
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->newSet()Ljava/util/Set;

    move-result-object p2

    goto :goto_e

    :cond_c
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->discoveredServiceNames:Ljava/util/Set;

    :goto_e
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->discoveredServiceNames:Ljava/util/Set;

    .line 231
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object p2

    .line 232
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    .line 233
    const-string v1, ""

    if-eqz p2, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object p2, v1

    .line 234
    :goto_1c
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getSubtypes()Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p2, p3, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    return-void
.end method


# virtual methods
.method setServiceDiscovered(Ljava/lang/String;)Z
    .registers 2

    .line 243
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->discoveredServiceNames:Ljava/util/Set;

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method unsetServiceDiscovered(Ljava/lang/String;)Z
    .registers 2

    .line 252
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->discoveredServiceNames:Ljava/util/Set;

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method updateDiscoveryOffloadHostname(Ljava/lang/String;)V
    .registers 7

    .line 268
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    .line 272
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_13

    goto :goto_15

    :cond_13
    const-string p1, ""

    :goto_15
    invoke-direct {v0, v2, v3, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    return-void
.end method
