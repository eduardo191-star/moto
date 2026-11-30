.class public Landroid/net/dns/HttpsRecord;
.super Ljava/lang/Object;
.source "HttpsRecord.java"


# static fields
.field public static final blacklist DEFAULT_ALPN_ID:Ljava/lang/String; = "http/1.1"

.field private static final blacklist DEFAULT_HTTPS_PORT_VALUE:I = 0x1bb


# instance fields
.field private final blacklist mIpHints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;


# direct methods
.method public constructor blacklist <init>(Landroid/net/Network;Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;)V
    .registers 5
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "httpsRecord"    # Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    const-string v0, "HTTPS DNS record cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 65
    iput-object p2, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 68
    .local v0, "ipHints":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getIpv4Hints()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 69
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getIpv6Hints()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 70
    invoke-static {p1, v0}, Landroid/net/connectivity/android/net/util/DnsUtils;->rfc6724Sort(Landroid/net/Network;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/net/dns/HttpsRecord;->mIpHints:Ljava/util/List;

    .line 71
    return-void
.end method


# virtual methods
.method public blacklist getAlpnIds()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getAlpnIds()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 122
    .local v0, "specifiedAlpns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->isNoDefaultAlpn()Z

    move-result v1

    if-nez v1, :cond_18

    .line 123
    const-string v1, "http/1.1"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    :cond_18
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getEchConfigList()Landroid/net/ssl/EchConfigList;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/ssl/InvalidEchDataException;
        }
    .end annotation

    .line 187
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getEchConfigList()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/ssl/EchConfigList;->fromBytes([B)Landroid/net/ssl/EchConfigList;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getIpAddressHints()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mIpHints:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getIpv4Hints()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 151
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getIpv4Hints()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getIpv6Hints()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getIpv6Hints()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getOwnerName()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getOwnerName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getPort()I
    .registers 3

    .line 134
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getPort()I

    move-result v0

    .line 136
    .local v0, "port":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    .line 137
    const/16 v1, 0x1bb

    return v1

    .line 139
    :cond_c
    return v0
.end method

.method public blacklist getPriority()I
    .registers 2

    .line 86
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getPriority()I

    move-result v0

    return v0
.end method

.method public blacklist getTargetName()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Landroid/net/dns/HttpsRecord;->mRecord:Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getTargetName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
