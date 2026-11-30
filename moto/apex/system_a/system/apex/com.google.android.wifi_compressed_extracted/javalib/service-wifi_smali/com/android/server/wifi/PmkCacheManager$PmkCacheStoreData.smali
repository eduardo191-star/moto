.class Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;
.super Ljava/lang/Object;
.source "PmkCacheManager.java"


# instance fields
.field public bssid:Landroid/net/MacAddress;

.field public data:Ljava/util/ArrayList;

.field public expirationTimeInSec:J

.field public macAddress:Landroid/net/MacAddress;


# direct methods
.method constructor <init>(Landroid/net/MacAddress;Landroid/net/MacAddress;Ljava/util/ArrayList;J)V
    .registers 6

    .line 262
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 263
    iput-object p1, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->macAddress:Landroid/net/MacAddress;

    .line 264
    iput-object p2, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->bssid:Landroid/net/MacAddress;

    .line 265
    iput-object p3, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->data:Ljava/util/ArrayList;

    .line 266
    iput-wide p4, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->expirationTimeInSec:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 282
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 283
    :cond_a
    check-cast p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    .line 284
    iget-wide v3, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->expirationTimeInSec:J

    iget-wide v5, p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->expirationTimeInSec:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_33

    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->macAddress:Landroid/net/MacAddress;

    iget-object v3, p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->macAddress:Landroid/net/MacAddress;

    .line 285
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->data:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->data:Ljava/util/ArrayList;

    .line 286
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    iget-object p0, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->bssid:Landroid/net/MacAddress;

    iget-object p1, p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->bssid:Landroid/net/MacAddress;

    .line 287
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    return v0

    :cond_33
    return v2
.end method

.method public hashCode()I
    .registers 5

    .line 292
    iget-object v0, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->macAddress:Landroid/net/MacAddress;

    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->data:Ljava/util/ArrayList;

    iget-wide v2, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->expirationTimeInSec:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->bssid:Landroid/net/MacAddress;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isValid(J)Z
    .registers 7

    .line 276
    iget-wide v0, p0, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->expirationTimeInSec:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_e

    cmp-long p0, v0, p1

    if-lez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method
