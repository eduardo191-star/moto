.class public final Landroid/net/wifi/rtt/ResponderConfig;
.super Ljava/lang/Object;
.source "ResponderConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/ResponderConfig$Builder;,
        Landroid/net/wifi/rtt/ResponderConfig$PreambleType;,
        Landroid/net/wifi/rtt/ResponderConfig$ChannelWidth;,
        Landroid/net/wifi/rtt/ResponderConfig$ResponderType;
    }
.end annotation


# static fields
.field private static final greylist-max-o AWARE_BAND_2_DISCOVERY_CHANNEL:I = 0x985

.field public static final whitelist CHANNEL_WIDTH_160MHZ:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANNEL_WIDTH_20MHZ:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANNEL_WIDTH_320MHZ:I = 0x5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANNEL_WIDTH_40MHZ:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANNEL_WIDTH_80MHZ:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANNEL_WIDTH_80MHZ_PLUS_MHZ:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/rtt/ResponderConfig;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DEFAULT_NTB_MAX_TIME_BETWEEN_MEASUREMENTS_MICROS:J = 0xe4e1c0L

.field private static final blacklist DEFAULT_NTB_MIN_TIME_BETWEEN_MEASUREMENTS_MICROS:J = 0x3d090L

.field public static final whitelist PREAMBLE_EHT:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PREAMBLE_HE:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PREAMBLE_HT:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PREAMBLE_LEGACY:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PREAMBLE_VHT:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RESPONDER_AP:I = 0x0

.field public static final whitelist RESPONDER_AWARE:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RESPONDER_P2P_CLIENT:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RESPONDER_P2P_GO:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RESPONDER_STA:I = 0x1

.field private static final greylist-max-o TAG:Ljava/lang/String; = "ResponderConfig"


# instance fields
.field public final whitelist centerFreq0:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist centerFreq1:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist channelWidth:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist frequency:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private blacklist mNtbMaxMeasurementTime:J

.field private blacklist mNtbMinMeasurementTime:J

.field private final blacklist mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

.field private final blacklist mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

.field private final blacklist mUsdPeerId:I

.field public final whitelist macAddress:Landroid/net/MacAddress;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist peerHandle:Landroid/net/wifi/aware/PeerHandle;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist preamble:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist responderType:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist supports80211azNtb:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public final whitelist supports80211mc:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProximityDetectionConfig(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/ProximityDetectionConfig;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecureRangingConfig(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/SecureRangingConfig;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/ResponderConfig;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisHeSupported(I)Z
    .registers 1

    invoke-static {p0}, Landroid/net/wifi/rtt/ResponderConfig;->isHeSupported(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisResponderTypeSupported(I)Z
    .registers 1

    invoke-static {p0}, Landroid/net/wifi/rtt/ResponderConfig;->isResponderTypeSupported(I)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1300
    new-instance v0, Landroid/net/wifi/rtt/ResponderConfig$1;

    invoke-direct {v0}, Landroid/net/wifi/rtt/ResponderConfig$1;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/ResponderConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/net/MacAddress;IZIIIII)V
    .registers 15
    .param p1, "macAddress"    # Landroid/net/MacAddress;
    .param p2, "responderType"    # I
    .param p3, "supports80211mc"    # Z
    .param p4, "channelWidth"    # I
    .param p5, "frequency"    # I
    .param p6, "centerFreq0"    # I
    .param p7, "centerFreq1"    # I
    .param p8, "preamble"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    const-wide/32 v0, 0x3d090

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 276
    const-wide/32 v2, 0xe4e1c0

    iput-wide v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 339
    if-eqz p1, :cond_31

    .line 343
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    .line 344
    const/4 v4, 0x0

    iput-object v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 345
    iput p2, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    .line 346
    iput-boolean p3, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    .line 347
    iput p4, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    .line 348
    iput p5, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    .line 349
    iput p6, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    .line 350
    iput p7, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    .line 351
    iput p8, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    .line 352
    const/4 v5, 0x0

    iput-boolean v5, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    .line 353
    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 354
    iput-wide v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 355
    iput-object v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 356
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    .line 357
    iput-object v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 358
    return-void

    .line 340
    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid ResponderConfig - must specify a MAC address"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor greylist-max-o <init>(Landroid/net/MacAddress;Landroid/net/wifi/aware/PeerHandle;IZIIIII)V
    .registers 15
    .param p1, "macAddress"    # Landroid/net/MacAddress;
    .param p2, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p3, "responderType"    # I
    .param p4, "supports80211mc"    # Z
    .param p5, "channelWidth"    # I
    .param p6, "frequency"    # I
    .param p7, "centerFreq0"    # I
    .param p8, "centerFreq1"    # I
    .param p9, "preamble"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    const-wide/32 v0, 0x3d090

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 276
    const-wide/32 v2, 0xe4e1c0

    iput-wide v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 438
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    .line 439
    iput-object p2, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 440
    iput p3, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    .line 441
    iput-boolean p4, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    .line 442
    iput p5, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    .line 443
    iput p6, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    .line 444
    iput p7, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    .line 445
    iput p8, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    .line 446
    iput p9, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    .line 447
    const/4 v4, 0x0

    iput-boolean v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    .line 448
    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 449
    iput-wide v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 450
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 451
    const/4 v1, -0x1

    iput v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    .line 452
    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 453
    return-void
.end method

.method public constructor whitelist <init>(Landroid/net/wifi/aware/PeerHandle;IZIIIII)V
    .registers 15
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "responderType"    # I
    .param p3, "supports80211mc"    # Z
    .param p4, "channelWidth"    # I
    .param p5, "frequency"    # I
    .param p6, "centerFreq0"    # I
    .param p7, "centerFreq1"    # I
    .param p8, "preamble"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    const-wide/32 v0, 0x3d090

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 276
    const-wide/32 v2, 0xe4e1c0

    iput-wide v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 389
    const/4 v4, 0x0

    iput-object v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    .line 390
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 391
    iput p2, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    .line 392
    iput-boolean p3, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    .line 393
    iput p4, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    .line 394
    iput p5, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    .line 395
    iput p6, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    .line 396
    iput p7, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    .line 397
    iput p8, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    .line 398
    const/4 v5, 0x0

    iput-boolean v5, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    .line 399
    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 400
    iput-wide v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 401
    iput-object v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 402
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    .line 403
    iput-object v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 404
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/wifi/rtt/ResponderConfig$Builder;)V
    .registers 4
    .param p1, "builder"    # Landroid/net/wifi/rtt/ResponderConfig$Builder;

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    const-wide/32 v0, 0x3d090

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 276
    const-wide/32 v0, 0xe4e1c0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 286
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmMacAddress(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_29

    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    if-nez v0, :cond_29

    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_21

    goto :goto_29

    .line 288
    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid ResponderConfig - must specify a MAC address or Peer handle or USD peer ID"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 292
    :cond_29
    :goto_29
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmMacAddress(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    .line 293
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 294
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmResponderType(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    .line 295
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmSupports80211Mc(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    .line 296
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmSupports80211azNtb(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    .line 297
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmChannelWidth(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    .line 298
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmFrequency(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    .line 299
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmCenterFreq0(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    .line 300
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmCenterFreq1(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    .line 301
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmPreamble(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    .line 302
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 303
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 304
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmSecureRangingConfig(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 305
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    .line 306
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->-$$Nest$fgetmProximityDetectionConfig(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/rtt/ProximityDetectionConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 307
    return-void
.end method

.method public static blacklist fromProximityDetectionPeer(Landroid/net/wifi/usd/DiscoveryResult;Landroid/net/wifi/rtt/ProximityDetectionConfig;Landroid/net/wifi/rtt/SecureRangingConfig;)Landroid/net/wifi/rtt/ResponderConfig;
    .registers 8
    .param p0, "peerInfo"    # Landroid/net/wifi/usd/DiscoveryResult;
    .param p1, "config"    # Landroid/net/wifi/rtt/ProximityDetectionConfig;
    .param p2, "secureRangingConfig"    # Landroid/net/wifi/rtt/SecureRangingConfig;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 621
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 624
    const-string v0, "peerInfo must not be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 625
    const-string v0, "config must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 626
    const-string v0, "secureRangingConfig must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 627
    invoke-virtual {p0}, Landroid/net/wifi/usd/DiscoveryResult;->getProximityRangingInfo()Landroid/net/wifi/usd/ProximityRangingInfo;

    move-result-object v0

    .line 628
    .local v0, "rangingInfo":Landroid/net/wifi/usd/ProximityRangingInfo;
    const/4 v1, 0x1

    if-eqz v0, :cond_2a

    .line 629
    invoke-virtual {v0}, Landroid/net/wifi/usd/ProximityRangingInfo;->isNtbSecureLtfRangingSupported()Z

    move-result v2

    if-nez v2, :cond_28

    .line 630
    invoke-virtual {v0}, Landroid/net/wifi/usd/ProximityRangingInfo;->isNtbNonSecureLtfRangingSupported()Z

    move-result v2

    if-eqz v2, :cond_2a

    :cond_28
    move v2, v1

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    .line 632
    .local v2, "is11azSupported":Z
    :goto_2b
    new-instance v3, Landroid/net/wifi/rtt/ResponderConfig$Builder;

    invoke-direct {v3}, Landroid/net/wifi/rtt/ResponderConfig$Builder;-><init>()V

    .line 633
    invoke-virtual {p0}, Landroid/net/wifi/usd/DiscoveryResult;->getPeerId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setUsdPeerId(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 634
    invoke-virtual {v3, v1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v1

    .line 635
    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->set80211azNtbSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v1

    .line 636
    invoke-virtual {v1, p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setProximityDetectionConfig(Landroid/net/wifi/rtt/ProximityDetectionConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v1

    .line 637
    invoke-virtual {v1, p2}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setSecureRangingConfig(Landroid/net/wifi/rtt/SecureRangingConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v1

    .line 638
    invoke-virtual {v1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->build()Landroid/net/wifi/rtt/ResponderConfig;

    move-result-object v1

    .line 632
    return-object v1

    .line 622
    .end local v0    # "rangingInfo":Landroid/net/wifi/usd/ProximityRangingInfo;
    .end local v2    # "is11azSupported":Z
    :cond_4d
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public static whitelist fromScanResult(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/rtt/ResponderConfig;
    .registers 20
    .param p0, "scanResult"    # Landroid/net/wifi/ScanResult;

    .line 461
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 462
    .local v1, "macAddress":Landroid/net/MacAddress;
    const/4 v2, 0x0

    .line 463
    .local v2, "responderType":I
    invoke-virtual {v0}, Landroid/net/wifi/ScanResult;->is80211mcResponder()Z

    move-result v3

    .line 464
    .local v3, "supports80211mc":Z
    invoke-virtual {v0}, Landroid/net/wifi/ScanResult;->is80211azNtbResponder()Z

    move-result v4

    .line 465
    .local v4, "supports80211azNtbRanging":Z
    iget v5, v0, Landroid/net/wifi/ScanResult;->channelWidth:I

    .line 466
    .local v5, "channelWidth":I
    iget v6, v0, Landroid/net/wifi/ScanResult;->frequency:I

    .line 467
    .local v6, "frequency":I
    iget v7, v0, Landroid/net/wifi/ScanResult;->centerFreq0:I

    .line 468
    .local v7, "centerFreq0":I
    iget v8, v0, Landroid/net/wifi/ScanResult;->centerFreq1:I

    .line 474
    .local v8, "centerFreq1":I
    if-nez v4, :cond_24

    invoke-static {v6}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v10

    if-eqz v10, :cond_22

    goto :goto_24

    :cond_22
    const/4 v10, 0x0

    goto :goto_25

    :cond_24
    :goto_24
    const/4 v10, 0x1

    .line 475
    .local v10, "isHeOrEhtAllowed":Z
    :goto_25
    iget-object v11, v0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    if-eqz v11, :cond_97

    iget-object v11, v0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    array-length v11, v11

    if-eqz v11, :cond_97

    .line 476
    const/4 v11, 0x0

    .line 477
    .local v11, "htCapabilitiesPresent":Z
    const/4 v12, 0x0

    .line 478
    .local v12, "vhtCapabilitiesPresent":Z
    const/4 v13, 0x0

    .line 479
    .local v13, "heCapabilitiesPresent":Z
    const/4 v14, 0x0

    .line 481
    .local v14, "ehtCapabilitiesPresent":Z
    iget-object v15, v0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    array-length v9, v15

    move/from16 v16, v14

    move v14, v13

    move v13, v12

    move v12, v11

    const/4 v11, 0x0

    .end local v11    # "htCapabilitiesPresent":Z
    .local v12, "htCapabilitiesPresent":Z
    .local v13, "vhtCapabilitiesPresent":Z
    .local v14, "heCapabilitiesPresent":Z
    .local v16, "ehtCapabilitiesPresent":Z
    :goto_3b
    if-ge v11, v9, :cond_7c

    aget-object v0, v15, v11

    .line 482
    .local v0, "ie":Landroid/net/wifi/ScanResult$InformationElement;
    move/from16 v17, v9

    iget v9, v0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    move/from16 v18, v10

    .end local v10    # "isHeOrEhtAllowed":Z
    .local v18, "isHeOrEhtAllowed":Z
    const/16 v10, 0x2d

    if-ne v9, v10, :cond_4c

    .line 483
    const/4 v9, 0x1

    move v12, v9

    .end local v12    # "htCapabilitiesPresent":Z
    .local v9, "htCapabilitiesPresent":Z
    goto :goto_73

    .line 484
    .end local v9    # "htCapabilitiesPresent":Z
    .restart local v12    # "htCapabilitiesPresent":Z
    :cond_4c
    iget v9, v0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v10, 0xbf

    if-ne v9, v10, :cond_55

    .line 485
    const/4 v9, 0x1

    move v13, v9

    .end local v13    # "vhtCapabilitiesPresent":Z
    .local v9, "vhtCapabilitiesPresent":Z
    goto :goto_73

    .line 486
    .end local v9    # "vhtCapabilitiesPresent":Z
    .restart local v13    # "vhtCapabilitiesPresent":Z
    :cond_55
    iget v9, v0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v10, 0xff

    if-ne v9, v10, :cond_64

    iget v9, v0, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v10, 0x23

    if-ne v9, v10, :cond_64

    .line 487
    const/4 v9, 0x1

    move v14, v9

    .end local v14    # "heCapabilitiesPresent":Z
    .local v9, "heCapabilitiesPresent":Z
    goto :goto_73

    .line 488
    .end local v9    # "heCapabilitiesPresent":Z
    .restart local v14    # "heCapabilitiesPresent":Z
    :cond_64
    iget v9, v0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v10, 0xff

    if-ne v9, v10, :cond_73

    iget v9, v0, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v10, 0x6c

    if-ne v9, v10, :cond_73

    .line 489
    const/4 v9, 0x1

    move/from16 v16, v9

    .line 481
    .end local v0    # "ie":Landroid/net/wifi/ScanResult$InformationElement;
    :cond_73
    :goto_73
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v9, v17

    move/from16 v10, v18

    goto :goto_3b

    .line 493
    .end local v18    # "isHeOrEhtAllowed":Z
    .restart local v10    # "isHeOrEhtAllowed":Z
    :cond_7c
    move/from16 v18, v10

    .end local v10    # "isHeOrEhtAllowed":Z
    .restart local v18    # "isHeOrEhtAllowed":Z
    if-eqz v16, :cond_84

    if-eqz v18, :cond_84

    .line 494
    const/4 v0, 0x4

    .local v0, "preamble":I
    goto :goto_96

    .line 495
    .end local v0    # "preamble":I
    :cond_84
    if-nez v4, :cond_95

    if-eqz v14, :cond_8b

    if-eqz v18, :cond_8b

    goto :goto_95

    .line 501
    :cond_8b
    if-eqz v13, :cond_8f

    .line 502
    const/4 v0, 0x2

    .restart local v0    # "preamble":I
    goto :goto_96

    .line 503
    .end local v0    # "preamble":I
    :cond_8f
    if-eqz v12, :cond_93

    .line 504
    const/4 v0, 0x1

    .restart local v0    # "preamble":I
    goto :goto_96

    .line 506
    .end local v0    # "preamble":I
    :cond_93
    const/4 v0, 0x0

    .restart local v0    # "preamble":I
    goto :goto_96

    .line 500
    .end local v0    # "preamble":I
    :cond_95
    :goto_95
    const/4 v0, 0x3

    .line 508
    .end local v12    # "htCapabilitiesPresent":Z
    .end local v13    # "vhtCapabilitiesPresent":Z
    .end local v14    # "heCapabilitiesPresent":Z
    .end local v16    # "ehtCapabilitiesPresent":Z
    .restart local v0    # "preamble":I
    :goto_96
    goto :goto_b3

    .line 475
    .end local v0    # "preamble":I
    .end local v18    # "isHeOrEhtAllowed":Z
    .restart local v10    # "isHeOrEhtAllowed":Z
    :cond_97
    move/from16 v18, v10

    .line 509
    .end local v10    # "isHeOrEhtAllowed":Z
    .restart local v18    # "isHeOrEhtAllowed":Z
    const-string v0, "ResponderConfig"

    const-string v9, "Scan Results do not contain IEs - using backup method to select preamble"

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    const/4 v0, 0x5

    if-ne v5, v0, :cond_a7

    if-eqz v18, :cond_a7

    .line 511
    const/4 v0, 0x4

    .restart local v0    # "preamble":I
    goto :goto_b3

    .line 512
    .end local v0    # "preamble":I
    :cond_a7
    if-eq v5, v0, :cond_b2

    const/4 v0, 0x2

    if-eq v5, v0, :cond_b2

    const/4 v0, 0x3

    if-ne v5, v0, :cond_b0

    goto :goto_b2

    .line 517
    :cond_b0
    const/4 v0, 0x1

    .restart local v0    # "preamble":I
    goto :goto_b3

    .line 515
    .end local v0    # "preamble":I
    :cond_b2
    :goto_b2
    const/4 v0, 0x2

    .line 521
    .restart local v0    # "preamble":I
    :goto_b3
    new-instance v9, Landroid/net/wifi/rtt/ResponderConfig$Builder;

    invoke-direct {v9}, Landroid/net/wifi/rtt/ResponderConfig$Builder;-><init>()V

    .line 522
    invoke-virtual {v9, v1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 523
    invoke-virtual {v9, v2}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 524
    invoke-virtual {v9, v3}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->set80211mcSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 525
    invoke-virtual {v9, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->set80211azNtbSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 526
    invoke-virtual {v9, v5}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setChannelWidth(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 527
    invoke-virtual {v9, v6}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setFrequencyMhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 528
    invoke-virtual {v9, v7}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setCenterFreq0Mhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 529
    invoke-virtual {v9, v8}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setCenterFreq1Mhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 530
    invoke-virtual {v9, v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setPreamble(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v9

    .line 532
    .local v9, "builder":Landroid/net/wifi/rtt/ResponderConfig$Builder;
    invoke-static/range {p0 .. p0}, Landroid/net/wifi/rtt/ResponderConfig;->isSecureRangingResponder(Landroid/net/wifi/ScanResult;)Z

    move-result v10

    if-eqz v10, :cond_e9

    .line 533
    invoke-static/range {p0 .. p0}, Landroid/net/wifi/rtt/ResponderConfig;->getSecureRangingConfig(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setSecureRangingConfig(Landroid/net/wifi/rtt/SecureRangingConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    .line 536
    :cond_e9
    invoke-virtual {v9}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->build()Landroid/net/wifi/rtt/ResponderConfig;

    move-result-object v10

    return-object v10
.end method

.method public static whitelist fromWifiAwarePeerHandleWithDefaults(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/ResponderConfig;
    .registers 3
    .param p0, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 592
    new-instance v0, Landroid/net/wifi/rtt/ResponderConfig$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;-><init>()V

    .line 593
    invoke-virtual {v0, p0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v0

    .line 594
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v0

    .line 595
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->build()Landroid/net/wifi/rtt/ResponderConfig;

    move-result-object v0

    .line 592
    return-object v0
.end method

.method public static whitelist fromWifiAwarePeerMacAddressWithDefaults(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/ResponderConfig;
    .registers 3
    .param p0, "macAddress"    # Landroid/net/MacAddress;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 572
    new-instance v0, Landroid/net/wifi/rtt/ResponderConfig$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;-><init>()V

    .line 573
    invoke-virtual {v0, p0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v0

    .line 574
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v0

    .line 575
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->build()Landroid/net/wifi/rtt/ResponderConfig;

    move-result-object v0

    .line 572
    return-object v0
.end method

.method private static blacklist getSecureRangingConfig(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/rtt/SecureRangingConfig;
    .registers 4
    .param p0, "scanResult"    # Landroid/net/wifi/ScanResult;

    .line 544
    new-instance v0, Landroid/net/wifi/rtt/PasnConfig$Builder;

    iget-object v1, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    .line 545
    invoke-static {v1}, Landroid/net/wifi/rtt/PasnConfig;->getBaseAkmsFromCapabilities(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    .line 546
    invoke-static {v2}, Landroid/net/wifi/rtt/PasnConfig;->getCiphersFromCapabilities(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/rtt/PasnConfig$Builder;-><init>(II)V

    .line 547
    .local v0, "pasnConfigBuilder":Landroid/net/wifi/rtt/PasnConfig$Builder;
    invoke-virtual {p0}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 548
    invoke-virtual {p0}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->setWifiSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/rtt/PasnConfig$Builder;

    .line 552
    :cond_1e
    new-instance v1, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;

    invoke-virtual {v0}, Landroid/net/wifi/rtt/PasnConfig$Builder;->build()Landroid/net/wifi/rtt/PasnConfig;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;-><init>(Landroid/net/wifi/rtt/PasnConfig;)V

    .line 553
    invoke-virtual {p0}, Landroid/net/wifi/ScanResult;->isSecureHeLtfSupported()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;->setSecureHeLtfEnabled(Z)Landroid/net/wifi/rtt/SecureRangingConfig$Builder;

    move-result-object v1

    .line 554
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;->setRangingFrameProtectionEnabled(Z)Landroid/net/wifi/rtt/SecureRangingConfig$Builder;

    move-result-object v1

    .line 555
    invoke-virtual {v1}, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;->build()Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object v1

    .line 552
    return-object v1
.end method

.method private static blacklist isHeSupported(I)Z
    .registers 3
    .param p0, "preamble"    # I

    .line 1262
    if-eqz p0, :cond_9

    const/4 v0, 0x1

    if-eq p0, v0, :cond_9

    const/4 v1, 0x2

    if-eq p0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private static blacklist isResponderTypeSupported(I)Z
    .registers 2
    .param p0, "responderType"    # I

    .line 642
    packed-switch p0, :pswitch_data_8

    .line 650
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 646
    :pswitch_5
    nop

    .line 652
    const/4 v0, 0x1

    return v0

    :pswitch_data_8
    .packed-switch 0x0
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method private static blacklist isSecureRangingResponder(Landroid/net/wifi/ScanResult;)Z
    .registers 3
    .param p0, "scanResult"    # Landroid/net/wifi/ScanResult;

    .line 540
    iget-object v0, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    if-eqz v0, :cond_10

    iget-object v0, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v1, "PASN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist translateFromLocalToScanResultChannelWidth(I)I
    .registers 4
    .param p0, "localChannelWidth"    # I

    .line 1450
    packed-switch p0, :pswitch_data_28

    .line 1464
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "translateFromLocalChannelWidth: bad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1462
    :pswitch_1c
    const/4 v0, 0x5

    return v0

    .line 1460
    :pswitch_1e
    const/4 v0, 0x4

    return v0

    .line 1458
    :pswitch_20
    const/4 v0, 0x3

    return v0

    .line 1456
    :pswitch_22
    const/4 v0, 0x2

    return v0

    .line 1454
    :pswitch_24
    const/4 v0, 0x1

    return v0

    .line 1452
    :pswitch_26
    const/4 v0, 0x0

    return v0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
    .end packed-switch
.end method

.method public static blacklist translateFromLocalToScanResultPreamble(I)I
    .registers 4
    .param p0, "localPreamble"    # I

    .line 1505
    packed-switch p0, :pswitch_data_26

    .line 1517
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "translateFromLocalPreamble: bad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1515
    :pswitch_1c
    const/4 v0, 0x4

    return v0

    .line 1513
    :pswitch_1e
    const/4 v0, 0x3

    return v0

    .line 1511
    :pswitch_20
    const/4 v0, 0x2

    return v0

    .line 1509
    :pswitch_22
    const/4 v0, 0x1

    return v0

    .line 1507
    :pswitch_24
    const/4 v0, 0x0

    return v0

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
    .end packed-switch
.end method

.method public static blacklist translateFromScanResultToLocalChannelWidth(I)I
    .registers 4
    .param p0, "scanResultChannelWidth"    # I

    .line 1421
    packed-switch p0, :pswitch_data_28

    .line 1435
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "translateFromScanResultChannelWidth: bad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1433
    :pswitch_1c
    const/4 v0, 0x5

    return v0

    .line 1431
    :pswitch_1e
    const/4 v0, 0x4

    return v0

    .line 1429
    :pswitch_20
    const/4 v0, 0x3

    return v0

    .line 1427
    :pswitch_22
    const/4 v0, 0x2

    return v0

    .line 1425
    :pswitch_24
    const/4 v0, 0x1

    return v0

    .line 1423
    :pswitch_26
    const/4 v0, 0x0

    return v0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
    .end packed-switch
.end method

.method public static blacklist translateFromScanResultToLocalPreamble(I)I
    .registers 4
    .param p0, "scanResultPreamble"    # I

    .line 1479
    packed-switch p0, :pswitch_data_26

    .line 1491
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "translateFromScanResultPreamble: bad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1489
    :pswitch_1c
    const/4 v0, 0x4

    return v0

    .line 1487
    :pswitch_1e
    const/4 v0, 0x3

    return v0

    .line 1485
    :pswitch_20
    const/4 v0, 0x2

    return v0

    .line 1483
    :pswitch_22
    const/4 v0, 0x1

    return v0

    .line 1481
    :pswitch_24
    const/4 v0, 0x0

    return v0

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
    .end packed-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 1266
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 1353
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 1354
    return v0

    .line 1357
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/rtt/ResponderConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 1358
    return v2

    .line 1361
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1363
    .local v1, "lhs":Landroid/net/wifi/rtt/ResponderConfig;
    iget-object v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    iget-object v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    iget-object v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget-object v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    if-ne v3, v4, :cond_7c

    iget-boolean v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    if-ne v3, v4, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    if-ne v3, v4, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    if-ne v3, v4, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    if-ne v3, v4, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    if-ne v3, v4, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    if-ne v3, v4, :cond_7c

    iget-boolean v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    if-ne v3, v4, :cond_7c

    iget-wide v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_7c

    iget-wide v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_7c

    iget-object v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    iget-object v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 1371
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    iget v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    if-ne v3, v4, :cond_7c

    iget-object v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    iget-object v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 1373
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    goto :goto_7d

    :cond_7c
    move v0, v2

    .line 1363
    :goto_7d
    return v0
.end method

.method public whitelist getCenterFreq0Mhz()I
    .registers 2

    .line 773
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    return v0
.end method

.method public whitelist getCenterFreq1Mhz()I
    .registers 2

    .line 784
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    return v0
.end method

.method public whitelist getChannelWidth()I
    .registers 2

    .line 753
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v0}, Landroid/net/wifi/rtt/ResponderConfig;->translateFromLocalToScanResultChannelWidth(I)I

    move-result v0

    return v0
.end method

.method public whitelist getFrequencyMhz()I
    .registers 2

    .line 761
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    return v0
.end method

.method public whitelist getMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 683
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    return-object v0
.end method

.method public blacklist getNtbMaxTimeBetweenMeasurementsMicros()J
    .registers 3

    .line 822
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    return-wide v0
.end method

.method public blacklist getNtbMinTimeBetweenMeasurementsMicros()J
    .registers 3

    .line 812
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    return-wide v0
.end method

.method public blacklist getPeerHandle()Landroid/net/wifi/aware/PeerHandle;
    .registers 2

    .line 707
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object v0
.end method

.method public whitelist getPreamble()I
    .registers 2

    .line 793
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-static {v0}, Landroid/net/wifi/rtt/ResponderConfig;->translateFromLocalToScanResultPreamble(I)I

    move-result v0

    return v0
.end method

.method public blacklist getProximityDetectionConfig()Landroid/net/wifi/rtt/ProximityDetectionConfig;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 860
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 863
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    return-object v0

    .line 861
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getResponderType()I
    .registers 2

    .line 802
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    return v0
.end method

.method public whitelist getSecureRangingConfig()Landroid/net/wifi/rtt/SecureRangingConfig;
    .registers 2

    .line 846
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    return-object v0
.end method

.method public blacklist getUsdPeerId()I
    .registers 2

    .line 723
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 726
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    return v0

    .line 724
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 16

    .line 1378
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget v4, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    .line 1379
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-boolean v9, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget-wide v10, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 1380
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget-wide v11, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-object v12, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    iget v13, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-object v14, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    filled-new-array/range {v0 .. v14}, [Ljava/lang/Object;

    move-result-object v0

    .line 1378
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist is80211azNtbSupported()Z
    .registers 2

    .line 741
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    return v0
.end method

.method public whitelist is80211mcSupported()Z
    .registers 2

    .line 732
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    return v0
.end method

.method public greylist-max-o isValid(Z)Z
    .registers 7
    .param p1, "awareSupported"    # Z

    .line 663
    const/4 v0, 0x0

    .line 664
    .local v0, "identifierCount":I
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    if-eqz v1, :cond_7

    add-int/lit8 v0, v0, 0x1

    .line 665
    :cond_7
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-eqz v1, :cond_d

    add-int/lit8 v0, v0, 0x1

    .line 666
    :cond_d
    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_14

    add-int/lit8 v0, v0, 0x1

    .line 668
    :cond_14
    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-static {v1}, Landroid/net/wifi/rtt/ResponderConfig;->isResponderTypeSupported(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1e

    return v2

    .line 669
    :cond_1e
    const/4 v1, 0x1

    if-eq v0, v1, :cond_22

    .line 670
    return v2

    .line 672
    :cond_22
    if-nez p1, :cond_2a

    iget v3, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2a

    .line 673
    return v2

    .line 675
    :cond_2a
    return v1
.end method

.method public blacklist setNtbMaxTimeBetweenMeasurementsMicros(J)V
    .registers 3
    .param p1, "ntbMaxMeasurementTime"    # J

    .line 836
    iput-wide p1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    .line 837
    return-void
.end method

.method public blacklist setNtbMinTimeBetweenMeasurementsMicros(J)V
    .registers 3
    .param p1, "ntbMinMeasurementTime"    # J

    .line 829
    iput-wide p1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    .line 830
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 1386
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "ResponderConfig: macAddress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1387
    const-string v1, ", peerHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v1, :cond_1a

    const-string v1, "<null>"

    goto :goto_22

    :cond_1a
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v1, v1, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1388
    const-string v1, ", usdPeerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1389
    const-string v1, ", responderType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1390
    const-string v1, ", supports80211mc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1391
    const-string v1, ", channelWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1392
    const-string v1, ", frequency="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1393
    const-string v1, ", centerFreq0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1394
    const-string v1, ", centerFreq1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1395
    const-string v1, ", preamble="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1396
    const-string v1, ", supports80211azNtb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1397
    const-string v1, ", mNtbMinMeasurementTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1398
    const-string v1, ", mNtbMaxMeasurementTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1400
    .local v0, "sb":Ljava/lang/StringBuffer;
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    if-eqz v1, :cond_b9

    .line 1401
    const-string v1, ", mSecureRangingConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1403
    :cond_b9
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    if-eqz v1, :cond_c8

    .line 1404
    const-string v1, ", mProximityDetectionConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1407
    :cond_c8
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 1271
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_a

    .line 1272
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_12

    .line 1274
    :cond_a
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1275
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, p1, p2}, Landroid/net/MacAddress;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1277
    :goto_12
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v0, :cond_1a

    .line 1278
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_24

    .line 1280
    :cond_1a
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1281
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v0, v0, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1283
    :goto_24
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1284
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1285
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1286
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1287
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1288
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1289
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1290
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1291
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMinMeasurementTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1292
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mNtbMaxMeasurementTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1293
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1294
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 1295
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mUsdPeerId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1296
    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1298
    :cond_6b
    return-void
.end method
