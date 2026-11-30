.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;
.super Ljava/lang/Object;
.source "MdnsServiceCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CacheKey"
.end annotation


# instance fields
.field private final mHashCode:I

.field final mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

.field final mUpperCaseServiceType:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mUpperCaseServiceType:Ljava/lang/String;

    .line 66
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 71
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    const/16 v0, 0x1f

    add-int/2addr p1, v0

    mul-int/2addr p1, v0

    .line 72
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->hashCode()I

    move-result p2

    add-int/2addr p1, p2

    .line 73
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mHashCode:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 84
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 87
    :cond_a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mUpperCaseServiceType:Ljava/lang/String;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mUpperCaseServiceType:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 88
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 77
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mHashCode:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CacheKey{ ServiceType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mUpperCaseServiceType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
