.class Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;
.super Ljava/lang/Object;
.source "ConfigurationUtils.java"


# instance fields
.field private final mParams:Ljava/lang/Object;


# direct methods
.method static bridge synthetic -$$Nest$fgetmParams(Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    return-object p0
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .registers 2

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    iput-object p1, p0, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    return-void
.end method

.method public static groupUwbPeersByParams(Ljava/util/Collection;)Ljava/util/Map;
    .registers 5

    .line 217
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 218
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/ranging/raw/RawRangingDevice;

    .line 219
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getUwbRangingParams()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v2

    if-nez v2, :cond_22

    goto :goto_9

    .line 221
    :cond_22
    new-instance v2, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;

    .line 222
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getUwbRangingParams()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;-><init>(Ljava/lang/Object;)V

    .line 224
    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 225
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/x/ranging/com/google/common/collect/BiMap;

    .line 226
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    iget-object v2, v2, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    check-cast v2, Landroid/ranging/uwb/UwbRangingParams;

    .line 227
    invoke-virtual {v2}, Landroid/ranging/uwb/UwbRangingParams;->getPeerAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v2

    .line 225
    invoke-interface {v3, v1, v2}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 230
    :cond_47
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    iget-object v3, v2, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    check-cast v3, Landroid/ranging/uwb/UwbRangingParams;

    .line 231
    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingParams;->getPeerAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v3

    .line 229
    invoke-static {v1, v3}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->create(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_5f
    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 253
    :cond_4
    instance-of v0, p1, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    check-cast p1, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;

    .line 255
    iget-object p0, p0, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    instance-of v0, p0, Landroid/ranging/uwb/UwbRangingParams;

    if-eqz v0, :cond_20

    check-cast p0, Landroid/ranging/uwb/UwbRangingParams;

    .line 256
    iget-object p1, p1, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    instance-of v0, p1, Landroid/ranging/uwb/UwbRangingParams;

    if-eqz v0, :cond_20

    check-cast p1, Landroid/ranging/uwb/UwbRangingParams;

    .line 258
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbRangingParams;->peerIgnoringEquals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_20
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 243
    iget-object p0, p0, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->mParams:Ljava/lang/Object;

    instance-of v0, p0, Landroid/ranging/uwb/UwbRangingParams;

    if-eqz v0, :cond_1e

    check-cast p0, Landroid/ranging/uwb/UwbRangingParams;

    const/4 v0, 0x0

    .line 244
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->peerIgnoringHashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 246
    :cond_1e
    const-string p0, "Provided params object is not supported"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
