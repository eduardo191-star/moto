.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DiscoveryOffloadInfo"
.end annotation


# instance fields
.field public final hostname:Ljava/lang/String;

.field public final serviceName:Ljava/lang/String;

.field public final serviceType:Ljava/lang/String;

.field public final subtypes:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .registers 5

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    .line 169
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    .line 170
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    .line 171
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->hostname:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 198
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 201
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    .line 202
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    .line 203
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    .line 204
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->hostname:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->hostname:Ljava/lang/String;

    .line 205
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 216
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->hostname:Ljava/lang/String;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FilterRepliesInfo{serviceName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", serviceType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subtypes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", hostname=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->hostname:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
