.class public Landroid/net/wifi/aware/WifiAwareManager;
.super Ljava/lang/Object;
.source "WifiAwareManager.java"


# annotations
.annotation runtime Landroid/annotation/RestrictedForEnvironment;
    environments = {
        "SDK Runtime"
    }
    from = 0x22
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/aware/WifiAwareManager$WifiAwareEventCallbackProxy;,
        Landroid/net/wifi/aware/WifiAwareManager$WifiAwareDiscoverySessionCallbackProxy;,
        Landroid/net/wifi/aware/WifiAwareManager$InstantModeBand;,
        Landroid/net/wifi/aware/WifiAwareManager$SessionResumptionFailedReasonCode;,
        Landroid/net/wifi/aware/WifiAwareManager$SessionSuspensionFailedReasonCode;,
        Landroid/net/wifi/aware/WifiAwareManager$DiscoveryLostReasonCode;,
        Landroid/net/wifi/aware/WifiAwareManager$DataPathRole;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_WIFI_AWARE_RESOURCE_CHANGED:Ljava/lang/String; = "android.net.wifi.aware.action.WIFI_AWARE_RESOURCE_CHANGED"

.field public static final whitelist ACTION_WIFI_AWARE_STATE_CHANGED:Ljava/lang/String; = "android.net.wifi.aware.action.WIFI_AWARE_STATE_CHANGED"

.field private static final greylist-max-o DBG:Z = false

.field public static final whitelist EXTRA_AWARE_RESOURCES:Ljava/lang/String; = "android.net.wifi.aware.extra.AWARE_RESOURCES"

.field private static final greylist-max-o TAG:Ljava/lang/String; = "WifiAwareManager"

.field private static final greylist-max-o VDBG:Z = false

.field public static final whitelist WIFI_AWARE_DATA_PATH_ROLE_INITIATOR:I = 0x0

.field public static final whitelist WIFI_AWARE_DATA_PATH_ROLE_RESPONDER:I = 0x1

.field public static final whitelist WIFI_AWARE_DISCOVERY_LOST_REASON_PEER_NOT_VISIBLE:I = 0x1

.field public static final whitelist WIFI_AWARE_DISCOVERY_LOST_REASON_UNKNOWN:I = 0x0

.field public static final whitelist WIFI_AWARE_RESUME_INTERNAL_ERROR:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AWARE_RESUME_INVALID_SESSION:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AWARE_RESUME_REDUNDANT_REQUEST:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AWARE_SUSPEND_CANNOT_SUSPEND:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AWARE_SUSPEND_INTERNAL_ERROR:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AWARE_SUSPEND_INVALID_SESSION:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AWARE_SUSPEND_REDUNDANT_REQUEST:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field


# instance fields
.field private final greylist-max-o mContext:Landroid/content/Context;

.field private final greylist-max-o mLock:Ljava/lang/Object;

.field private final greylist-max-o mService:Landroid/net/wifi/aware/IWifiAwareManager;


# direct methods
.method public constructor greylist-max-o <init>(Landroid/content/Context;Landroid/net/wifi/aware/IWifiAwareManager;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/wifi/aware/IWifiAwareManager;

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mLock:Ljava/lang/Object;

    .line 321
    iput-object p1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    .line 322
    iput-object p2, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    .line 323
    return-void
.end method

.method public static blacklist createTxtRecordMap([B)Ljava/util/Map;
    .registers 14
    .param p0, "txtRecordTlvBuffer"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1556
    const-string v0, "txtRecordTlvBuffer cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1557
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {p0, v1, v2, v0}, Landroid/net/wifi/aware/TlvBufferUtils;->isValidEndian([BIILjava/nio/ByteOrder;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 1560
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;

    invoke-direct {v0, v1, v2, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;-><init>(II[B)V

    .line 1561
    .local v0, "iter":Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;
    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v3}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 1562
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1563
    .local v3, "txtRecord":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_22
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;

    .line 1564
    .local v5, "elem":Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;
    iget v6, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->type:I

    const/4 v7, 0x4

    if-ne v6, v7, :cond_6b

    .line 1565
    new-instance v6, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;

    .line 1566
    invoke-virtual {v5}, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->getRawData()[B

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v8, v1, v7}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;-><init>(II[B)V

    .line 1567
    .local v6, "txtIter":Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;
    invoke-virtual {v6}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_41
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;

    .line 1568
    .local v9, "txtElem":Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;
    iget v10, v9, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->type:I

    if-nez v10, :cond_6a

    .line 1569
    new-instance v10, Ljava/lang/String;

    invoke-virtual {v9}, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->getRawData()[B

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/String;-><init>([B)V

    const-string v11, "="

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 1570
    .local v10, "keyValue":[Ljava/lang/String;
    array-length v11, v10

    if-ne v11, v2, :cond_6a

    .line 1571
    aget-object v11, v10, v8

    aget-object v12, v10, v1

    invoke-interface {v3, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1574
    .end local v9    # "txtElem":Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;
    .end local v10    # "keyValue":[Ljava/lang/String;
    :cond_6a
    goto :goto_41

    .line 1576
    .end local v5    # "elem":Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;
    .end local v6    # "txtIter":Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;
    :cond_6b
    goto :goto_22

    .line 1577
    :cond_6c
    return-object v3

    .line 1558
    .end local v0    # "iter":Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;
    .end local v3    # "txtRecord":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_6d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid txtRecordTlvBuffer provided"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist createTxtRecordTlvBuffer(Ljava/util/Map;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[B"
        }
    .end annotation

    .line 1529
    .local p0, "txtRecord":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "txtRecord cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1530
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    .line 1531
    .local v0, "txt":Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;
    const v3, 0xffff

    invoke-virtual {v0, v3}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocate(I)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1532
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 1533
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_65

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_65

    .line 1536
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putString(ILjava/lang/String;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1537
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_1a

    .line 1534
    .restart local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_65
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "TXT record key or value cannot be empty."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1538
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_6d
    new-instance v1, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    .line 1539
    .local v1, "tlvBuffer":Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->setByteOrder(Ljava/nio/ByteOrder;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1540
    const v2, 0x10002

    invoke-virtual {v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocate(I)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1541
    const/4 v2, 0x4

    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putByteArray(I[B)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1543
    invoke-virtual {v1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object v2

    return-object v2
.end method

.method private blacklist getAttributionSourceInternal()Landroid/content/AttributionSource;
    .registers 3

    .line 611
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    .line 613
    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    .line 611
    if-eqz v0, :cond_12

    .line 612
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/Context;->createDeviceContext(I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    goto :goto_16

    .line 613
    :cond_12
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    .line 611
    :goto_16
    return-object v0
.end method


# virtual methods
.method public whitelist attach(Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;Landroid/os/Handler;)V
    .registers 11
    .param p1, "attachCallback"    # Landroid/net/wifi/aware/AttachCallback;
    .param p2, "identityChangedListener"    # Landroid/net/wifi/aware/IdentityChangedListener;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 533
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v1, p3

    .end local p1    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .end local p2    # "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    .end local p3    # "handler":Landroid/os/Handler;
    .local v1, "handler":Landroid/os/Handler;
    .local v3, "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .local v4, "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/WifiAwareManager;->attach(Landroid/os/Handler;Landroid/net/wifi/aware/ConfigRequest;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;ZLjava/util/concurrent/Executor;)V

    .line 534
    return-void
.end method

.method public whitelist attach(Landroid/net/wifi/aware/AttachCallback;Landroid/os/Handler;)V
    .registers 10
    .param p1, "attachCallback"    # Landroid/net/wifi/aware/AttachCallback;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 483
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v3, p1

    move-object v1, p2

    .end local p1    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .end local p2    # "handler":Landroid/os/Handler;
    .local v1, "handler":Landroid/os/Handler;
    .local v3, "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/WifiAwareManager;->attach(Landroid/os/Handler;Landroid/net/wifi/aware/ConfigRequest;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;ZLjava/util/concurrent/Executor;)V

    .line 484
    return-void
.end method

.method public whitelist attach(Landroid/net/wifi/aware/ConfigRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;)V
    .registers 13
    .param p1, "configRequest"    # Landroid/net/wifi/aware/ConfigRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "attachCallback"    # Landroid/net/wifi/aware/AttachCallback;
    .param p4, "identityChangedListener"    # Landroid/net/wifi/aware/IdentityChangedListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 562
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 565
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    const/4 v2, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v7, p2

    move-object v4, p3

    move-object v5, p4

    .end local p1    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .end local p4    # "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    .local v3, "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .local v4, "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .local v5, "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    .local v7, "executor":Ljava/util/concurrent/Executor;
    invoke-virtual/range {v1 .. v7}, Landroid/net/wifi/aware/WifiAwareManager;->attach(Landroid/os/Handler;Landroid/net/wifi/aware/ConfigRequest;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;ZLjava/util/concurrent/Executor;)V

    .line 568
    return-void

    .line 563
    .end local v3    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .end local v4    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .end local v5    # "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    .end local v7    # "executor":Ljava/util/concurrent/Executor;
    .restart local p1    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .restart local p2    # "executor":Ljava/util/concurrent/Executor;
    .restart local p3    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .restart local p4    # "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    :cond_17
    move-object v3, p1

    .end local p1    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .restart local v3    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public blacklist attach(Landroid/os/Handler;Landroid/net/wifi/aware/ConfigRequest;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;ZLjava/util/concurrent/Executor;)V
    .registers 23
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "configRequest"    # Landroid/net/wifi/aware/ConfigRequest;
    .param p3, "attachCallback"    # Landroid/net/wifi/aware/AttachCallback;
    .param p4, "identityChangedListener"    # Landroid/net/wifi/aware/IdentityChangedListener;
    .param p5, "forOffloading"    # Z
    .param p6, "executor"    # Ljava/util/concurrent/Executor;

    .line 581
    move-object/from16 v1, p0

    if-eqz p3, :cond_6d

    .line 585
    iget-object v6, v1, Landroid/net/wifi/aware/WifiAwareManager;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 586
    move-object/from16 v0, p6

    .line 587
    .local v0, "localExecutor":Ljava/util/concurrent/Executor;
    if-nez v0, :cond_20

    .line 588
    :try_start_b
    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    if-nez p1, :cond_19

    .line 589
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_1b

    :cond_19
    move-object/from16 v3, p1

    :goto_1b
    invoke-direct {v2, v3}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_63

    move-object v0, v2

    goto :goto_21

    .line 587
    :cond_20
    move-object v2, v0

    .line 593
    .end local v0    # "localExecutor":Ljava/util/concurrent/Executor;
    .local v2, "localExecutor":Ljava/util/concurrent/Executor;
    :goto_21
    :try_start_21
    new-instance v3, Landroid/os/Binder;

    invoke-direct {v3}, Landroid/os/Binder;-><init>()V

    .line 594
    .local v3, "binder":Landroid/os/Binder;
    new-instance v14, Landroid/os/Bundle;

    invoke-direct {v14}, Landroid/os/Bundle;-><init>()V

    .line 595
    .local v14, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 596
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 597
    invoke-direct {v1}, Landroid/net/wifi/aware/WifiAwareManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v4

    .line 596
    invoke-virtual {v14, v0, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 599
    :cond_3a
    iget-object v7, v1, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v0, v1, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v9

    iget-object v0, v1, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Landroid/net/wifi/aware/WifiAwareManager$WifiAwareEventCallbackProxy;

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object v0, v11

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/aware/WifiAwareManager$WifiAwareEventCallbackProxy;-><init>(Landroid/net/wifi/aware/WifiAwareManager;Ljava/util/concurrent/Executor;Landroid/os/Binder;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;)V

    if-eqz p4, :cond_56

    const/4 v0, 0x1

    goto :goto_57

    :cond_56
    const/4 v0, 0x0

    :goto_57
    move v13, v0

    move-object/from16 v12, p2

    move/from16 v15, p5

    move-object v8, v3

    .end local v3    # "binder":Landroid/os/Binder;
    .local v8, "binder":Landroid/os/Binder;
    invoke-interface/range {v7 .. v15}, Landroid/net/wifi/aware/IWifiAwareManager;->connect(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLandroid/os/Bundle;Z)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_60} :catch_65
    .catchall {:try_start_21 .. :try_end_60} :catchall_63

    .line 605
    .end local v8    # "binder":Landroid/os/Binder;
    .end local v14    # "extras":Landroid/os/Bundle;
    nop

    .line 606
    .end local v2    # "localExecutor":Ljava/util/concurrent/Executor;
    :try_start_61
    monitor-exit v6

    .line 607
    return-void

    .line 606
    :catchall_63
    move-exception v0

    goto :goto_6b

    .line 603
    .restart local v2    # "localExecutor":Ljava/util/concurrent/Executor;
    :catch_65
    move-exception v0

    .line 604
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    .end local p0    # "this":Landroid/net/wifi/aware/WifiAwareManager;
    .end local p1    # "handler":Landroid/os/Handler;
    .end local p2    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .end local p3    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .end local p4    # "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    .end local p5    # "forOffloading":Z
    .end local p6    # "executor":Ljava/util/concurrent/Executor;
    throw v1

    .line 606
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v2    # "localExecutor":Ljava/util/concurrent/Executor;
    .restart local p0    # "this":Landroid/net/wifi/aware/WifiAwareManager;
    .restart local p1    # "handler":Landroid/os/Handler;
    .restart local p2    # "configRequest":Landroid/net/wifi/aware/ConfigRequest;
    .restart local p3    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .restart local p4    # "identityChangedListener":Landroid/net/wifi/aware/IdentityChangedListener;
    .restart local p5    # "forOffloading":Z
    .restart local p6    # "executor":Ljava/util/concurrent/Executor;
    :goto_6b
    monitor-exit v6
    :try_end_6c
    .catchall {:try_start_61 .. :try_end_6c} :catchall_63

    throw v0

    .line 582
    :cond_6d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null callback provided"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist attachOffload(Ljava/util/concurrent/Executor;Landroid/net/wifi/aware/AttachCallback;)V
    .registers 10
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "attachCallback"    # Landroid/net/wifi/aware/AttachCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1513
    if-eqz p1, :cond_d

    .line 1516
    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v6, p1

    move-object v3, p2

    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .local v3, "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .local v6, "executor":Ljava/util/concurrent/Executor;
    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/WifiAwareManager;->attach(Landroid/os/Handler;Landroid/net/wifi/aware/ConfigRequest;Landroid/net/wifi/aware/AttachCallback;Landroid/net/wifi/aware/IdentityChangedListener;ZLjava/util/concurrent/Executor;)V

    .line 1517
    return-void

    .line 1514
    .end local v3    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .end local v6    # "executor":Ljava/util/concurrent/Executor;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    :cond_d
    move-object v6, p1

    move-object v3, p2

    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .restart local v3    # "attachCallback":Landroid/net/wifi/aware/AttachCallback;
    .restart local v6    # "executor":Ljava/util/concurrent/Executor;
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Null executor provided"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public greylist-max-o createNetworkSpecifier(IIILandroid/net/wifi/aware/PeerHandle;[BLjava/lang/String;)Landroid/net/NetworkSpecifier;
    .registers 19
    .param p1, "clientId"    # I
    .param p2, "role"    # I
    .param p3, "sessionId"    # I
    .param p4, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p5, "pmk"    # [B
    .param p6, "passphrase"    # Ljava/lang/String;

    .line 860
    move-object/from16 v11, p4

    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    const/16 v1, 0x1d

    invoke-static {v0, v1}, Landroid/net/wifi/aware/WifiAwareUtils;->isLegacyVersion(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 865
    const/4 v0, 0x1

    if-eqz p2, :cond_1a

    if-ne p2, v0, :cond_12

    goto :goto_1a

    .line 867
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "createNetworkSpecifier: Invalid \'role\' argument when creating a network specifier"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 871
    :cond_1a
    :goto_1a
    if-eqz p2, :cond_26

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    const/16 v3, 0x1c

    invoke-static {v1, v3}, Landroid/net/wifi/aware/WifiAwareUtils;->isLegacyVersion(Landroid/content/Context;I)Z

    move-result v1

    if-nez v1, :cond_28

    .line 873
    :cond_26
    if-eqz v11, :cond_43

    .line 879
    :cond_28
    move v1, v0

    new-instance v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 880
    const/4 v3, 0x0

    if-nez v11, :cond_2f

    goto :goto_30

    .line 881
    :cond_2f
    move v1, v3

    .line 885
    :goto_30
    if-eqz v11, :cond_34

    iget v3, v11, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    :cond_34
    move v5, v3

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v6, 0x0

    move v3, p1

    move v2, p2

    move v4, p3

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v10}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;-><init>(IIIII[B[BLjava/lang/String;II)V

    .line 879
    return-object v0

    .line 874
    :cond_43
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "createNetworkSpecifier: Invalid peer handle - cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 861
    :cond_4b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "API deprecated - use WifiAwareNetworkSpecifier.Builder"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o createNetworkSpecifier(II[B[BLjava/lang/String;)Landroid/net/NetworkSpecifier;
    .registers 17
    .param p1, "clientId"    # I
    .param p2, "role"    # I
    .param p3, "peer"    # [B
    .param p4, "pmk"    # [B
    .param p5, "passphrase"    # Ljava/lang/String;

    .line 902
    if-eqz p2, :cond_e

    const/4 v0, 0x1

    if-ne p2, v0, :cond_6

    goto :goto_e

    .line 904
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "createNetworkSpecifier: Invalid \'role\' argument when creating a network specifier"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 908
    :cond_e
    :goto_e
    if-eqz p2, :cond_1a

    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    const/16 v1, 0x1c

    invoke-static {v0, v1}, Landroid/net/wifi/aware/WifiAwareUtils;->isLegacyVersion(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 910
    :cond_1a
    if-eqz p3, :cond_40

    .line 915
    :cond_1c
    if-eqz p3, :cond_2b

    array-length v0, p3

    const/4 v1, 0x6

    if-ne v0, v1, :cond_23

    goto :goto_2b

    .line 916
    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "createNetworkSpecifier: Invalid peer MAC address"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 919
    :cond_2b
    :goto_2b
    new-instance v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 920
    if-nez p3, :cond_31

    const/4 v1, 0x3

    goto :goto_32

    .line 921
    :cond_31
    const/4 v1, 0x2

    :goto_32
    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v3, p1

    move v2, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    invoke-direct/range {v0 .. v10}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;-><init>(IIIII[B[BLjava/lang/String;II)V

    .line 919
    return-object v0

    .line 911
    :cond_40
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "createNetworkSpecifier: Invalid peer MAC - cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o disconnect(ILandroid/os/Binder;)V
    .registers 5
    .param p1, "clientId"    # I
    .param p2, "binder"    # Landroid/os/Binder;

    .line 621
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareManager;->disconnect(ILandroid/os/IBinder;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 624
    nop

    .line 625
    return-void

    .line 622
    :catch_7
    move-exception v0

    .line 623
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist enableInstantCommunicationMode(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 391
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 395
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/net/wifi/aware/IWifiAwareManager;->enableInstantCommunicationMode(Ljava/lang/String;Z)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_11} :catch_13

    .line 398
    nop

    .line 399
    return-void

    .line 396
    :catch_13
    move-exception v0

    .line 397
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 392
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_19
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;
    .registers 3

    .line 454
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareManager;->getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 455
    :catch_7
    move-exception v0

    .line 456
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getCharacteristics()Landroid/net/wifi/aware/Characteristics;
    .registers 3

    .line 434
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 435
    :catch_7
    move-exception v0

    .line 436
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getMasterPreference(ILandroid/os/Binder;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "clientId"    # I
    .param p2, "binder"    # Landroid/os/Binder;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Binder;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 643
    .local p4, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 644
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 646
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    new-instance v1, Landroid/net/wifi/aware/WifiAwareManager$1;

    invoke-direct {v1, p0, p3, p4}, Landroid/net/wifi/aware/WifiAwareManager$1;-><init>(Landroid/net/wifi/aware/WifiAwareManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/aware/IWifiAwareManager;->getMasterPreference(ILandroid/os/IBinder;Landroid/net/wifi/IIntegerListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 655
    nop

    .line 656
    return-void

    .line 653
    :catch_16
    move-exception v0

    .line 654
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getPairedDevices(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 1423
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Ljava/lang/String;>;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1424
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1426
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    .line 1427
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/net/wifi/aware/WifiAwareManager$3;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/aware/WifiAwareManager$3;-><init>(Landroid/net/wifi/aware/WifiAwareManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 1426
    invoke-interface {v0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager;->getPairedDevices(Ljava/lang/String;Landroid/net/wifi/IListListener;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_1a} :catch_1c

    .line 1436
    nop

    .line 1437
    return-void

    .line 1434
    :catch_1c
    move-exception v0

    .line 1435
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist initiateBootStrappingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;I[B)V
    .registers 12
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p4, "method"    # I
    .param p5, "ssi"    # [B

    .line 823
    if-eqz p3, :cond_1d

    .line 832
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v3, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_6} :catch_12

    move v1, p1

    move v2, p2

    move v4, p4

    move-object v5, p5

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .end local p4    # "method":I
    .end local p5    # "ssi":[B
    .local v1, "clientId":I
    .local v2, "sessionId":I
    .local v4, "method":I
    .local v5, "ssi":[B
    :try_start_a
    invoke-interface/range {v0 .. v5}, Landroid/net/wifi/aware/IWifiAwareManager;->initiateBootStrappingSetupRequest(IIII[B)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_d} :catch_f

    .line 836
    nop

    .line 837
    return-void

    .line 834
    :catch_f
    move-exception v0

    move-object p1, v0

    goto :goto_18

    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "method":I
    .end local v5    # "ssi":[B
    .restart local p1    # "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "method":I
    .restart local p5    # "ssi":[B
    :catch_12
    move-exception v0

    move v1, p1

    move v2, p2

    move v4, p4

    move-object v5, p5

    move-object p1, v0

    .line 835
    .end local p2    # "sessionId":I
    .end local p4    # "method":I
    .end local p5    # "ssi":[B
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    .restart local v4    # "method":I
    .restart local v5    # "ssi":[B
    .local p1, "e":Landroid/os/RemoteException;
    :goto_18
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2

    .line 824
    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "method":I
    .end local v5    # "ssi":[B
    .local p1, "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "method":I
    .restart local p5    # "ssi":[B
    :cond_1d
    move v1, p1

    move v2, p2

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "initiateBootStrappingSetupRequest: invalid peerHandle - must be non-null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public blacklist initiateNanPairingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 14
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p4, "password"    # Ljava/lang/String;
    .param p5, "pairingDeviceAlias"    # Ljava/lang/String;
    .param p6, "cipherSuite"    # I

    .line 780
    if-eqz p3, :cond_1f

    .line 789
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v3, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_6} :catch_13

    move v1, p1

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .end local p4    # "password":Ljava/lang/String;
    .end local p5    # "pairingDeviceAlias":Ljava/lang/String;
    .end local p6    # "cipherSuite":I
    .local v1, "clientId":I
    .local v2, "sessionId":I
    .local v4, "password":Ljava/lang/String;
    .local v5, "pairingDeviceAlias":Ljava/lang/String;
    .local v6, "cipherSuite":I
    :try_start_b
    invoke-interface/range {v0 .. v6}, Landroid/net/wifi/aware/IWifiAwareManager;->initiateNanPairingSetupRequest(IIILjava/lang/String;Ljava/lang/String;I)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_10

    .line 793
    nop

    .line 794
    return-void

    .line 791
    :catch_10
    move-exception v0

    move-object p1, v0

    goto :goto_1a

    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "password":Ljava/lang/String;
    .end local v5    # "pairingDeviceAlias":Ljava/lang/String;
    .end local v6    # "cipherSuite":I
    .restart local p1    # "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "password":Ljava/lang/String;
    .restart local p5    # "pairingDeviceAlias":Ljava/lang/String;
    .restart local p6    # "cipherSuite":I
    :catch_13
    move-exception v0

    move v1, p1

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    move-object p1, v0

    .line 792
    .end local p2    # "sessionId":I
    .end local p4    # "password":Ljava/lang/String;
    .end local p5    # "pairingDeviceAlias":Ljava/lang/String;
    .end local p6    # "cipherSuite":I
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    .restart local v4    # "password":Ljava/lang/String;
    .restart local v5    # "pairingDeviceAlias":Ljava/lang/String;
    .restart local v6    # "cipherSuite":I
    .local p1, "e":Landroid/os/RemoteException;
    :goto_1a
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2

    .line 781
    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "password":Ljava/lang/String;
    .end local v5    # "pairingDeviceAlias":Ljava/lang/String;
    .end local v6    # "cipherSuite":I
    .local p1, "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "password":Ljava/lang/String;
    .restart local p5    # "pairingDeviceAlias":Ljava/lang/String;
    .restart local p6    # "cipherSuite":I
    :cond_1f
    move v1, p1

    move v2, p2

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "initiateNanPairingRequest: invalid peerHandle - must be non-null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public whitelist isAvailable()Z
    .registers 3

    .line 336
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareManager;->isUsageEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 337
    :catch_7
    move-exception v0

    .line 338
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isDeviceAttached()Z
    .registers 3

    .line 353
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareManager;->isDeviceAttached()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 354
    :catch_7
    move-exception v0

    .line 355
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isInstantCommunicationModeEnabled()Z
    .registers 3

    .line 410
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 414
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareManager;->isInstantCommunicationModeEnabled()Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_d

    return v0

    .line 415
    :catch_d
    move-exception v0

    .line 416
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 411
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist isOpportunisticModeEnabled(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1366
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1367
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1370
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/net/wifi/aware/WifiAwareManager$2;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/aware/WifiAwareManager$2;-><init>(Landroid/net/wifi/aware/WifiAwareManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager;->isOpportunisticModeEnabled(Ljava/lang/String;Landroid/net/wifi/IBooleanListener;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_1a} :catch_1c

    .line 1382
    nop

    .line 1383
    return-void

    .line 1380
    :catch_1c
    move-exception v0

    .line 1381
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isSetChannelOnDataPathSupported()Z
    .registers 3

    .line 369
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareManager;->isSetChannelOnDataPathSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 370
    :catch_7
    move-exception v0

    .line 371
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o publish(ILandroid/os/Looper;Landroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/DiscoverySessionCallback;)V
    .registers 15
    .param p1, "clientId"    # I
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "publishConfig"    # Landroid/net/wifi/aware/PublishConfig;
    .param p4, "callback"    # Landroid/net/wifi/aware/DiscoverySessionCallback;

    .line 663
    if-eqz p4, :cond_40

    .line 668
    :try_start_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v7, v0

    .line 669
    .local v7, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 670
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 671
    invoke-direct {p0}, Landroid/net/wifi/aware/WifiAwareManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 670
    invoke-virtual {v7, v0, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 673
    :cond_17
    iget-object v6, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v9

    new-instance v0, Landroid/net/wifi/aware/WifiAwareManager$WifiAwareDiscoverySessionCallbackProxy;

    const/4 v3, 0x1

    move-object v1, p0

    move v5, p1

    move-object v2, p2

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/aware/WifiAwareManager$WifiAwareDiscoverySessionCallbackProxy;-><init>(Landroid/net/wifi/aware/WifiAwareManager;Landroid/os/Looper;ZLandroid/net/wifi/aware/DiscoverySessionCallback;I)V

    move v4, p1

    move-object v5, p3

    move-object v1, v6

    move-object v2, v8

    move-object v3, v9

    move-object v6, v0

    invoke-interface/range {v1 .. v7}, Landroid/net/wifi/aware/IWifiAwareManager;->publish(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;Landroid/os/Bundle;)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_38} :catch_3a

    .line 679
    .end local v7    # "extras":Landroid/os/Bundle;
    nop

    .line 680
    return-void

    .line 677
    :catch_3a
    move-exception v0

    .line 678
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 664
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_40
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null callback provided"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist releaseDataPath(IILandroid/net/wifi/aware/PeerHandle;)V
    .registers 6
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 1490
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v1, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/aware/IWifiAwareManager;->releaseDataPath(III)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_9

    .line 1493
    nop

    .line 1495
    return-void

    .line 1491
    :catch_9
    move-exception v0

    .line 1492
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removePairedDevice(Ljava/lang/String;)V
    .registers 4
    .param p1, "alias"    # Ljava/lang/String;

    .line 1408
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/net/wifi/aware/IWifiAwareManager;->removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 1411
    nop

    .line 1412
    return-void

    .line 1409
    :catch_d
    move-exception v0

    .line 1410
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist requestDataPath(IILandroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;)V
    .registers 7
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p4, "request"    # Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 1467
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v1, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-interface {v0, p1, p2, v1, p4}, Landroid/net/wifi/aware/IWifiAwareManager;->requestDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_9

    .line 1470
    nop

    .line 1471
    return-void

    .line 1468
    :catch_9
    move-exception v0

    .line 1469
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    .registers 6
    .param p1, "uid"    # I
    .param p2, "peerIds"    # [I
    .param p3, "callback"    # Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;

    .line 844
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/aware/IWifiAwareManager;->requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 847
    nop

    .line 848
    return-void

    .line 845
    :catch_7
    move-exception v0

    .line 846
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist resetPairedDevices()V
    .registers 3

    .line 1393
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/aware/IWifiAwareManager;->resetPairedDevices(Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 1396
    nop

    .line 1397
    return-void

    .line 1394
    :catch_d
    move-exception v0

    .line 1395
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist respondToDataPath(IILandroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;Z)V
    .registers 12
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p4, "request"    # Landroid/net/wifi/aware/AwareDataPathRequest;
    .param p5, "accept"    # Z

    .line 1479
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v3, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_10

    move v1, p1

    move v2, p2

    move-object v4, p4

    move v5, p5

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .end local p4    # "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .end local p5    # "accept":Z
    .local v1, "clientId":I
    .local v2, "sessionId":I
    .local v4, "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .local v5, "accept":Z
    :try_start_8
    invoke-interface/range {v0 .. v5}, Landroid/net/wifi/aware/IWifiAwareManager;->respondToDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;Z)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_b} :catch_d

    .line 1482
    nop

    .line 1483
    return-void

    .line 1480
    :catch_d
    move-exception v0

    move-object p1, v0

    goto :goto_16

    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .end local v5    # "accept":Z
    .restart local p1    # "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .restart local p5    # "accept":Z
    :catch_10
    move-exception v0

    move v1, p1

    move v2, p2

    move-object v4, p4

    move v5, p5

    move-object p1, v0

    .line 1481
    .end local p2    # "sessionId":I
    .end local p4    # "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .end local p5    # "accept":Z
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    .restart local v4    # "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .restart local v5    # "accept":Z
    .local p1, "e":Landroid/os/RemoteException;
    :goto_16
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2
.end method

.method public blacklist responseNanPairingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;ILjava/lang/String;Ljava/lang/String;ZI)V
    .registers 18
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p4, "requestId"    # I
    .param p5, "password"    # Ljava/lang/String;
    .param p6, "pairingDeviceAlias"    # Ljava/lang/String;
    .param p7, "accept"    # Z
    .param p8, "cipherSuite"    # I

    .line 802
    if-eqz p3, :cond_1a

    .line 811
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v3, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    move v1, p1

    move v2, p2

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Landroid/net/wifi/aware/IWifiAwareManager;->responseNanPairingSetupRequest(IIIILjava/lang/String;Ljava/lang/String;ZI)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_12} :catch_14

    .line 815
    nop

    .line 816
    return-void

    .line 813
    :catch_14
    move-exception v0

    .line 814
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 803
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "initiateNanPairingRequest: invalid peerHandle - must be non-null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist resume(II)V
    .registers 5
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I

    .line 1455
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareManager;->resume(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1458
    nop

    .line 1459
    return-void

    .line 1456
    :catch_7
    move-exception v0

    .line 1457
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o sendMessage(IILandroid/net/wifi/aware/PeerHandle;[BII)V
    .registers 14
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p4, "message"    # [B
    .param p5, "messageId"    # I
    .param p6, "retryCount"    # I

    .line 756
    if-eqz p3, :cond_1f

    .line 768
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget v3, p3, Landroid/net/wifi/aware/PeerHandle;->peerId:I
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_6} :catch_13

    move v1, p1

    move v2, p2

    move-object v4, p4

    move v5, p5

    move v6, p6

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .end local p4    # "message":[B
    .end local p5    # "messageId":I
    .end local p6    # "retryCount":I
    .local v1, "clientId":I
    .local v2, "sessionId":I
    .local v4, "message":[B
    .local v5, "messageId":I
    .local v6, "retryCount":I
    :try_start_b
    invoke-interface/range {v0 .. v6}, Landroid/net/wifi/aware/IWifiAwareManager;->sendMessage(III[BII)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_10

    .line 772
    nop

    .line 773
    return-void

    .line 770
    :catch_10
    move-exception v0

    move-object p1, v0

    goto :goto_1a

    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "message":[B
    .end local v5    # "messageId":I
    .end local v6    # "retryCount":I
    .restart local p1    # "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "message":[B
    .restart local p5    # "messageId":I
    .restart local p6    # "retryCount":I
    :catch_13
    move-exception v0

    move v1, p1

    move v2, p2

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object p1, v0

    .line 771
    .end local p2    # "sessionId":I
    .end local p4    # "message":[B
    .end local p5    # "messageId":I
    .end local p6    # "retryCount":I
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    .restart local v4    # "message":[B
    .restart local v5    # "messageId":I
    .restart local v6    # "retryCount":I
    .local p1, "e":Landroid/os/RemoteException;
    :goto_1a
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2

    .line 757
    .end local v1    # "clientId":I
    .end local v2    # "sessionId":I
    .end local v4    # "message":[B
    .end local v5    # "messageId":I
    .end local v6    # "retryCount":I
    .local p1, "clientId":I
    .restart local p2    # "sessionId":I
    .restart local p4    # "message":[B
    .restart local p5    # "messageId":I
    .restart local p6    # "retryCount":I
    :cond_1f
    move v1, p1

    move v2, p2

    .end local p1    # "clientId":I
    .end local p2    # "sessionId":I
    .restart local v1    # "clientId":I
    .restart local v2    # "sessionId":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "sendMessage: invalid peerHandle - must be non-null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public whitelist setAwareParams(Landroid/net/wifi/aware/AwareParams;)V
    .registers 4
    .param p1, "params"    # Landroid/net/wifi/aware/AwareParams;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1333
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/aware/IWifiAwareManager;->setAwareParams(Landroid/net/wifi/aware/AwareParams;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1336
    nop

    .line 1337
    return-void

    .line 1334
    :catch_7
    move-exception v0

    .line 1335
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setMasterPreference(ILandroid/os/Binder;I)V
    .registers 6
    .param p1, "clientId"    # I
    .param p2, "binder"    # Landroid/os/Binder;
    .param p3, "mp"    # I

    .line 632
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/aware/IWifiAwareManager;->setMasterPreference(ILandroid/os/IBinder;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 635
    nop

    .line 636
    return-void

    .line 633
    :catch_7
    move-exception v0

    .line 634
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setOpportunisticModeEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 1350
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v1, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/net/wifi/aware/IWifiAwareManager;->setOpportunisticModeEnabled(Ljava/lang/String;Z)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 1353
    nop

    .line 1354
    return-void

    .line 1351
    :catch_d
    move-exception v0

    .line 1352
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o subscribe(ILandroid/os/Looper;Landroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/DiscoverySessionCallback;)V
    .registers 15
    .param p1, "clientId"    # I
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "subscribeConfig"    # Landroid/net/wifi/aware/SubscribeConfig;
    .param p4, "callback"    # Landroid/net/wifi/aware/DiscoverySessionCallback;

    .line 706
    if-eqz p4, :cond_40

    .line 711
    :try_start_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v7, v0

    .line 712
    .local v7, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 713
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 714
    invoke-direct {p0}, Landroid/net/wifi/aware/WifiAwareManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 713
    invoke-virtual {v7, v0, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 716
    :cond_17
    iget-object v6, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v9

    new-instance v0, Landroid/net/wifi/aware/WifiAwareManager$WifiAwareDiscoverySessionCallbackProxy;

    const/4 v3, 0x0

    move-object v1, p0

    move v5, p1

    move-object v2, p2

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/aware/WifiAwareManager$WifiAwareDiscoverySessionCallbackProxy;-><init>(Landroid/net/wifi/aware/WifiAwareManager;Landroid/os/Looper;ZLandroid/net/wifi/aware/DiscoverySessionCallback;I)V

    move v4, p1

    move-object v5, p3

    move-object v1, v6

    move-object v2, v8

    move-object v3, v9

    move-object v6, v0

    invoke-interface/range {v1 .. v7}, Landroid/net/wifi/aware/IWifiAwareManager;->subscribe(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;Landroid/os/Bundle;)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_38} :catch_3a

    .line 722
    .end local v7    # "extras":Landroid/os/Bundle;
    nop

    .line 723
    return-void

    .line 720
    :catch_3a
    move-exception v0

    .line 721
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 707
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_40
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null callback provided"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist suspend(II)V
    .registers 5
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I

    .line 1444
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareManager;->suspend(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1447
    nop

    .line 1448
    return-void

    .line 1445
    :catch_7
    move-exception v0

    .line 1446
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o terminateSession(II)V
    .registers 5
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I

    .line 747
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareManager;->terminateSession(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 750
    nop

    .line 751
    return-void

    .line 748
    :catch_7
    move-exception v0

    .line 749
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V
    .registers 6
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "publishConfig"    # Landroid/net/wifi/aware/PublishConfig;

    .line 690
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/aware/IWifiAwareManager;->updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 693
    nop

    .line 694
    return-void

    .line 691
    :catch_7
    move-exception v0

    .line 692
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V
    .registers 6
    .param p1, "clientId"    # I
    .param p2, "sessionId"    # I
    .param p3, "subscribeConfig"    # Landroid/net/wifi/aware/SubscribeConfig;

    .line 733
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/WifiAwareManager;->mService:Landroid/net/wifi/aware/IWifiAwareManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/aware/IWifiAwareManager;->updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 736
    nop

    .line 737
    return-void

    .line 734
    :catch_7
    move-exception v0

    .line 735
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
