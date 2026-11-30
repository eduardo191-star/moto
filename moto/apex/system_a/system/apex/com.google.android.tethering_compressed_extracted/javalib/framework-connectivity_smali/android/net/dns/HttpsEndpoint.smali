.class public Landroid/net/dns/HttpsEndpoint;
.super Ljava/lang/Object;
.source "HttpsEndpoint.java"


# instance fields
.field private final blacklist mHttpsRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/dns/HttpsRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mIpAddresses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/net/Network;Ljava/util/List;Ljava/util/List;)V
    .registers 5
    .param p1, "network"    # Landroid/net/Network;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "Ljava/util/List<",
            "Landroid/net/dns/HttpsRecord;",
            ">;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;)V"
        }
    .end annotation

    .line 68
    .local p2, "httpsRecords":Ljava/util/List;, "Ljava/util/List<Landroid/net/dns/HttpsRecord;>;"
    .local p3, "ipAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p2, p0, Landroid/net/dns/HttpsEndpoint;->mHttpsRecords:Ljava/util/List;

    .line 70
    invoke-static {p1, p3}, Landroid/net/connectivity/android/net/util/DnsUtils;->rfc6724Sort(Landroid/net/Network;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/net/dns/HttpsEndpoint;->mIpAddresses:Ljava/util/List;

    .line 71
    return-void
.end method


# virtual methods
.method public blacklist getHttpsRecords()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/dns/HttpsRecord;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Landroid/net/dns/HttpsEndpoint;->mHttpsRecords:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getIpAddresses()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Landroid/net/dns/HttpsEndpoint;->mIpAddresses:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
