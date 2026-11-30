.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;
.super Ljava/lang/Object;
.source "MdnsMultinetworkSocketClient.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;
    }
.end annotation


# static fields
.field private static final DBG:Z

.field private static final TAG:Ljava/lang/String; = "MdnsMultinetworkSocketClient"


# instance fields
.field private mCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;

.field private final mHandler:Landroid/os/Handler;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

.field private mReceivedPacketNumber:I

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSocketPacketHandlers:Landroid/util/ArrayMap;

.field private final mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

.field private final mSocketRequests:Landroid/util/ArrayMap;


# direct methods
.method public static synthetic $r8$lambda$PSo2OdTkZvkVGV0ZRLz2C71_sa0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->lambda$sendPacketRequestingMulticastResponse$4(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$R30ZKBJb89JyZsOVPu9CnKclvA8(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)V
    .registers 4

    .line 289
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmActiveSocketKeys(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/util/ArrayMap;

    move-result-object p1

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)V

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TG0JlHgNbCRdJph8-sRQxBtphmQ(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 4

    if-nez p3, :cond_13

    .line 271
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    .line 272
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmSocketCreationCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_13
    return-void
.end method

.method public static synthetic $r8$lambda$UBo5QI4TJXzDRTB5A8rsWyjI86E(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->lambda$sendPacketRequestingUnicastResponse$5(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$arNlNxGYNaURCYsUyds8Kc4nwJU(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)V
    .registers 4

    .line 269
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmActiveSocketKeys(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/util/ArrayMap;

    move-result-object p1

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)V

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hG8qHJI54v-oyOYnZYg0FMpELiE(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 4

    if-nez p3, :cond_13

    .line 291
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    .line 292
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmSocketCreationCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_13
    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmOffloadCallbackCountPerInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSocketPacketHandlers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketPacketHandlers:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misSocketKeyActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->isSocketKeyActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeCleanupPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->maybeCleanupPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessResponsePacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;[BILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->processResponsePacket([BILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 51
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->DBG:Z

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->DBG:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 6

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    .line 60
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketPacketHandlers:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mReceivedPacketNumber:I

    .line 63
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    .line 69
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    .line 70
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 71
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-void
.end method

.method private getTargetSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;
    .registers 5

    const/4 v0, 0x0

    .line 172
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 173
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    .line 174
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmActiveSocketKeys(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/util/ArrayMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_26

    .line 176
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmActiveSocketKeys(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/util/ArrayMap;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    return-object p0

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method private isSocketKeyActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 161
    :goto_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 162
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    .line 163
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->-$$Nest$fgetmActiveSocketKeys(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/util/ArrayMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_21
    return v0
.end method

.method private synthetic lambda$sendPacketRequestingMulticastResponse$4(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 4

    .line 361
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->sendMdnsPackets(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void
.end method

.method private synthetic lambda$sendPacketRequestingUnicastResponse$5(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 4

    .line 379
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->sendMdnsPackets(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void
.end method

.method private maybeCleanupPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 4

    .line 184
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->isSocketKeyActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_14

    .line 185
    :cond_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketPacketHandlers:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;

    if-eqz p0, :cond_14

    .line 187
    invoke-virtual {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->removePacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V

    :cond_14
    :goto_14
    return-void
.end method

.method private processResponsePacket([BILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 7

    .line 336
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mReceivedPacketNumber:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mReceivedPacketNumber:I

    .line 340
    :try_start_6
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-static {p1, p2, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->parseResponse([BILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object p1
    :try_end_c
    .catch Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException; {:try_start_6 .. :try_end_c} :catch_14

    .line 351
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;

    if-eqz p0, :cond_2b

    .line 352
    invoke-interface {p0, p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;->onResponseReceived(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void

    :catch_14
    move-exception p1

    .line 342
    iget p2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;->code:I

    if-eq p2, v1, :cond_2b

    .line 343
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 344
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;

    if-eqz p0, :cond_2b

    .line 345
    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;->code:I

    invoke-interface {p0, v0, p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;->onFailedToParseMdnsResponse(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_2b
    return-void
.end method

.method private sendMdnsPackets(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 7

    .line 301
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->getTargetSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 303
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "No socket matches targetSocketKey="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 306
    :cond_1a
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_28

    .line 307
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->TAG:Ljava/lang/String;

    const-string p1, "No mDns packets to send"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 311
    :cond_28
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->checkAllPacketsWithSameAddress(Ljava/util/List;)Z

    move-result p2

    if-nez p2, :cond_4b

    .line 312
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Some mDNS packets have a different target address. addresses="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda6;

    invoke-direct {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda6;-><init>()V

    .line 313
    invoke-static {p1, p3}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->map(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 312
    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4b
    const/4 p2, 0x0

    .line 317
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/DatagramPacket;

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getSocketAddress()Ljava/net/SocketAddress;

    move-result-object v1

    check-cast v1, Ljava/net/InetSocketAddress;

    .line 318
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    instance-of v1, v1, Ljava/net/Inet6Address;

    .line 319
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/DatagramPacket;

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getSocketAddress()Ljava/net/SocketAddress;

    move-result-object v2

    check-cast v2, Ljava/net/InetSocketAddress;

    .line 320
    invoke-virtual {v2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    instance-of v2, v2, Ljava/net/Inet4Address;

    if-eqz p3, :cond_78

    .line 321
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasJoinedIpv4()Z

    move-result p3

    if-nez p3, :cond_79

    :cond_78
    const/4 p2, 0x1

    :cond_79
    if-eqz v1, :cond_83

    .line 323
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasJoinedIpv6()Z

    move-result p3

    if-eqz p3, :cond_83

    if-nez p2, :cond_8b

    :cond_83
    if-eqz v2, :cond_a7

    .line 324
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasJoinedIpv4()Z

    move-result p2

    if-eqz p2, :cond_a7

    .line 326
    :cond_8b
    :try_start_8b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/net/DatagramPacket;

    .line 327
    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_9e
    .catch Ljava/io/IOException; {:try_start_8b .. :try_end_9e} :catch_9f

    goto :goto_8f

    :catch_9f
    move-exception p1

    .line 330
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "Failed to send a mDNS packet."

    invoke-virtual {p0, p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a7
    return-void
.end method


# virtual methods
.method public getLooper()Landroid/os/Looper;
    .registers 1

    .line 251
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    return-object p0
.end method

.method public notifyNetworkRequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;)V
    .registers 7

    .line 222
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 223
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    if-nez v0, :cond_36

    .line 228
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->DBG:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "notifyNetworkRequested: network="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 229
    :cond_26
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    invoke-direct {v0, p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;)V

    .line 230
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {p3, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-virtual {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->requestSocket(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    return-void

    .line 225
    :cond_36
    const-string p0, "Can not register duplicated listener"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public notifyNetworkUnrequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 4

    .line 237
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 238
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    if-nez v0, :cond_23

    .line 240
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not be unrequested with unknown listener="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 243
    :cond_23
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->onNetworkUnrequested()V

    .line 245
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->unrequestSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    return-void
.end method

.method public notifyOffloadStart(Ljava/lang/String;)V
    .registers 5

    .line 261
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    .line 263
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 261
    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 265
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_2c

    .line 268
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->forEach(Ljava/util/function/BiConsumer;)V

    :cond_2c
    return-void
.end method

.method public notifyOffloadStop(Ljava/lang/String;)V
    .registers 6

    .line 281
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    .line 283
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 281
    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 285
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_31

    .line 287
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mOffloadCallbackCountPerInterface:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mSocketRequests:Landroid/util/ArrayMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->forEach(Ljava/util/function/BiConsumer;)V

    :cond_31
    return-void
.end method

.method public sendPacketRequestingMulticastResponse(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 6

    .line 361
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sendPacketRequestingMulticastResponse(Ljava/util/List;Z)V
    .registers 3

    .line 367
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "This socket client need to specify the socket tosend packet"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public sendPacketRequestingUnicastResponse(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 6

    .line 379
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sendPacketRequestingUnicastResponse(Ljava/util/List;Z)V
    .registers 3

    .line 385
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "This socket client need to specify the socket tosend packet"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;)V
    .registers 3

    .line 207
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 208
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;

    return-void
.end method

.method public supportsRequestingSpecificNetworks()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method
