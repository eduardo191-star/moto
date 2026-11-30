.class public Lcom/android/server/nearby/provider/ChreDiscoveryProvider;
.super Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;
.source "ChreDiscoveryProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;
    }
.end annotation


# static fields
.field public static final NANOAPP_ID:J = 0x476f6f676c001031L

.field public static final NANOAPP_MESSAGE_TYPE_CONFIG:I = 0x5

.field public static final NANOAPP_MESSAGE_TYPE_FILTER:I = 0x3

.field public static final NANOAPP_MESSAGE_TYPE_FILTER_RESULT:I = 0x4


# instance fields
.field private final mChreCallback:Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;

.field private final mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

.field private mChreStarted:Z

.field private mContext:Landroid/content/Context;

.field private final mIntentFilter:Landroid/content/IntentFilter;

.field private final mLock:Ljava/lang/Object;

.field private mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

.field private mScanFilters:Ljava/util/List;

.field private final mScreenBroadcastReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$bMyYvCiO4gj2XnahyzUICL0I3Tw(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Landroid/nearby/OffloadCapability$Builder;Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->lambda$queryOffloadCapability$0(Landroid/nearby/OffloadCapability$Builder;Landroid/nearby/aidl/IOffloadCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIntentFilter(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/IntentFilter;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mIntentFilter:Landroid/content/IntentFilter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNearbyConfiguration(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Lcom/android/server/nearby/NearbyConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScreenBroadcastReceiver(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/BroadcastReceiver;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScreenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmChreStarted(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreStarted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$msendScreenUpdate(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Ljava/lang/Boolean;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->sendScreenUpdate(Ljava/lang/Boolean;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/nearby/provider/ChreCommunication;Ljava/util/concurrent/Executor;)V
    .registers 4

    .line 101
    invoke-direct {p0, p1, p3}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;)V

    .line 75
    new-instance p3, Ljava/lang/Object;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mLock:Ljava/lang/Object;

    const/4 p3, 0x0

    .line 77
    iput-boolean p3, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreStarted:Z

    .line 87
    new-instance p3, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$1;

    invoke-direct {p3, p0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$1;-><init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)V

    iput-object p3, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScreenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 102
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mContext:Landroid/content/Context;

    .line 103
    iput-object p2, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

    .line 104
    new-instance p1, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;-><init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Lcom/android/server/nearby/provider/ChreDiscoveryProvider-IA;)V

    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCallback:Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;

    .line 105
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mIntentFilter:Landroid/content/IntentFilter;

    return-void
.end method

.method private synthetic lambda$queryOffloadCapability$0(Landroid/nearby/OffloadCapability$Builder;Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 7

    .line 156
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/ChreCommunication;->queryNanoAppVersion()J

    move-result-wide v0

    .line 157
    invoke-virtual {p1, v0, v1}, Landroid/nearby/OffloadCapability$Builder;->setVersion(J)Landroid/nearby/OffloadCapability$Builder;

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_11

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    .line 158
    :goto_12
    invoke-virtual {p1, p0}, Landroid/nearby/OffloadCapability$Builder;->setFastPairSupported(Z)Landroid/nearby/OffloadCapability$Builder;

    .line 160
    :try_start_15
    invoke-virtual {p1}, Landroid/nearby/OffloadCapability$Builder;->build()Landroid/nearby/OffloadCapability;

    move-result-object p0

    invoke-interface {p2, p0}, Landroid/nearby/aidl/IOffloadCallback;->onQueryComplete(Landroid/nearby/OffloadCapability;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1c} :catch_1d
    .catch Ljava/lang/NullPointerException; {:try_start_15 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    move-exception p0

    .line 162
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private sendFilters(Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;)V
    .registers 5

    const/4 v0, 0x3

    .line 228
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p1

    const-wide v1, 0x476f6f676c001031L    # 1.3057659520462519E36

    .line 227
    invoke-static {v1, v2, v0, p1}, Landroid/hardware/location/NanoAppMessage;->createMessageToNanoApp(JI[B)Landroid/hardware/location/NanoAppMessage;

    move-result-object p1

    .line 229
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/provider/ChreCommunication;->sendMessageToNanoApp(Landroid/hardware/location/NanoAppMessage;)Z

    move-result p0

    const-string p1, "NearbyService"

    if-eqz p0, :cond_1e

    .line 230
    const-string p0, "Successfully sent filters to CHRE."

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 233
    :cond_1e
    const-string p0, "Failed to send filters to CHRE."

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private sendScreenUpdate(Ljava/lang/Boolean;)V
    .registers 5

    .line 237
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;->setScreenOn(Z)Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    const/4 v0, 0x5

    .line 240
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p1

    const-wide v1, 0x476f6f676c001031L    # 1.3057659520462519E36

    .line 239
    invoke-static {v1, v2, v0, p1}, Landroid/hardware/location/NanoAppMessage;->createMessageToNanoApp(JI[B)Landroid/hardware/location/NanoAppMessage;

    move-result-object p1

    .line 241
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/provider/ChreCommunication;->sendMessageToNanoApp(Landroid/hardware/location/NanoAppMessage;)Z

    move-result p0

    const-string p1, "NearbyService"

    if-eqz p0, :cond_30

    .line 242
    const-string p0, "Successfully sent config to CHRE."

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 245
    :cond_30
    const-string p0, "Failed to send config to CHRE."

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private toProtoDataElement(Landroid/nearby/DataElement;)Lcom/android/server/nearby/service/proto/Blefilter$DataElement;
    .registers 3

    .line 218
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;

    move-result-object p0

    .line 219
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getKey()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;->setKey(I)Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;

    move-result-object p0

    .line 220
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->copyFrom([B)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;->setValue(Landroid/net/connectivity/com/google/protobuf/ByteString;)Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;

    move-result-object p0

    .line 221
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object p1

    array-length p1, p1

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;->setValueLength(I)Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;

    move-result-object p0

    .line 222
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    return-object p0
.end method

.method private toProtoPublicCredential(Landroid/nearby/PublicCredential;)Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;
    .registers 3

    .line 208
    invoke-virtual {p1}, Landroid/nearby/PublicCredential;->getAuthenticityKey()[B

    move-result-object p0

    array-length p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 209
    invoke-virtual {p1}, Landroid/nearby/PublicCredential;->getEncryptedMetadataKeyTag()[B

    move-result-object v0

    array-length v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 206
    const-string v0, "Returns a PublicCertificate with authenticity key size %d and encrypted metadata key tag size %d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "NearbyService"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;

    move-result-object p0

    .line 211
    invoke-virtual {p1}, Landroid/nearby/PublicCredential;->getAuthenticityKey()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->copyFrom([B)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;->setAuthenticityKey(Landroid/net/connectivity/com/google/protobuf/ByteString;)Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;

    move-result-object p0

    .line 213
    invoke-virtual {p1}, Landroid/nearby/PublicCredential;->getEncryptedMetadataKeyTag()[B

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/google/protobuf/ByteString;->copyFrom([B)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p1

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;->setMetadataEncryptionKeyTag(Landroid/net/connectivity/com/google/protobuf/ByteString;)Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    return-object p0
.end method

.method private updateFiltersLocked()V
    .registers 9

    .line 176
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScanFilters:Ljava/util/List;

    if-nez v0, :cond_c

    .line 177
    const-string p0, "NearbyService"

    const-string v0, "ScanFilters not set."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 180
    :cond_c
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;

    move-result-object v0

    .line 181
    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScanFilters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nearby/ScanFilter;

    .line 182
    check-cast v2, Landroid/nearby/PresenceScanFilter;

    .line 183
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    move-result-object v3

    .line 184
    invoke-virtual {v2}, Landroid/nearby/PresenceScanFilter;->getCredentials()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_30
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_44

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/nearby/PublicCredential;

    .line 185
    invoke-direct {p0, v5}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->toProtoPublicCredential(Landroid/nearby/PublicCredential;)Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;->addCertificate(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    goto :goto_30

    .line 187
    :cond_44
    invoke-virtual {v2}, Landroid/nearby/PresenceScanFilter;->getExtendedProperties()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4c
    :goto_4c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_82

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/nearby/DataElement;

    .line 188
    invoke-virtual {v5}, Landroid/nearby/DataElement;->getKey()I

    move-result v6

    const/16 v7, 0x9

    if-ne v6, v7, :cond_68

    .line 189
    invoke-direct {p0, v5}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->toProtoDataElement(Landroid/nearby/DataElement;)Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;->addDataElement(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    goto :goto_4c

    .line 190
    :cond_68
    iget-object v6, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-virtual {v6}, Lcom/android/server/nearby/NearbyConfiguration;->isTestAppSupported()Z

    move-result v6

    if-eqz v6, :cond_4c

    .line 191
    invoke-virtual {v5}, Landroid/nearby/DataElement;->getKey()I

    move-result v6

    invoke-static {v6}, Landroid/nearby/DataElement;->isTestDeType(I)Z

    move-result v6

    if-eqz v6, :cond_4c

    .line 192
    invoke-direct {p0, v5}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->toProtoDataElement(Landroid/nearby/DataElement;)Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;->addDataElement(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    goto :goto_4c

    .line 195
    :cond_82
    invoke-virtual {v2}, Landroid/nearby/PresenceScanFilter;->getPresenceActions()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9e

    .line 196
    invoke-virtual {v2}, Landroid/nearby/PresenceScanFilter;->getPresenceActions()Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v3, v2}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;->setIntent(I)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;

    .line 198
    :cond_9e
    invoke-virtual {v3}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v2

    check-cast v2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-virtual {v0, v2}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;->addFilter(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;

    goto/16 :goto_16

    .line 200
    :cond_a9
    iget-boolean v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreStarted:Z

    if-eqz v1, :cond_b6

    .line 201
    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->sendFilters(Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;)V

    :cond_b6
    return-void
.end method


# virtual methods
.method public available()Ljava/lang/Boolean;
    .registers 1

    .line 147
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-virtual {p0}, Lcom/android/server/nearby/provider/ChreCommunication;->available()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public getFiltersLocked()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/nearby/ScanFilter;",
            ">;"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 170
    :try_start_3
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScanFilters:Ljava/util/List;

    if-nez p0, :cond_9

    const/4 p0, 0x0

    goto :goto_d

    :cond_9
    invoke-static {p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1$$ExternalSyntheticBackport0;->m(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    :goto_d
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    .line 171
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public init()V
    .registers 5

    .line 110
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCommunication:Lcom/android/server/nearby/provider/ChreCommunication;

    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mChreCallback:Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;

    const-wide v2, 0x476f6f676c001031L    # 1.3057659520462519E36

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/nearby/provider/ChreCommunication;->start(Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;Ljava/util/Set;)V

    .line 111
    new-instance v0, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {v0}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    return-void
.end method

.method protected onSetScanFilters(Ljava/util/List;)V
    .registers 3

    .line 136
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_7

    const/4 p1, 0x0

    goto :goto_b

    .line 137
    :cond_7
    :try_start_7
    invoke-static {p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1$$ExternalSyntheticBackport0;->m(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    :goto_b
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScanFilters:Ljava/util/List;

    .line 138
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw p0
.end method

.method protected onStart()V
    .registers 3

    .line 116
    const-string v0, "NearbyService"

    const-string v1, "Start CHRE scan"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_a
    invoke-direct {p0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->updateFiltersLocked()V

    .line 119
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_f

    throw p0
.end method

.method protected onStop()V
    .registers 3

    .line 124
    const-string v0, "NearbyService"

    const-string v1, "Stop CHRE scan"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_a
    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScanFilters:Ljava/util/List;

    if-eqz v1, :cond_15

    .line 128
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->mScanFilters:Ljava/util/List;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_1a

    .line 130
    :cond_15
    :goto_15
    invoke-direct {p0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->updateFiltersLocked()V

    .line 131
    monitor-exit v0

    return-void

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_13

    throw p0
.end method

.method public queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 5

    .line 154
    new-instance v0, Landroid/nearby/OffloadCapability$Builder;

    invoke-direct {v0}, Landroid/nearby/OffloadCapability$Builder;-><init>()V

    .line 155
    iget-object v1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Landroid/nearby/OffloadCapability$Builder;Landroid/nearby/aidl/IOffloadCallback;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
