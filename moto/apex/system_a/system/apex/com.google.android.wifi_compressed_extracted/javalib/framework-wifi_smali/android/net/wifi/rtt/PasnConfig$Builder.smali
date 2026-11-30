.class public final Landroid/net/wifi/rtt/PasnConfig$Builder;
.super Ljava/lang/Object;
.source "PasnConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/PasnConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mBaseAkms:I

.field private final blacklist mCiphers:I

.field blacklist mPasnComebackCookie:[B

.field private blacklist mPassword:Ljava/lang/String;

.field private blacklist mPmk:[B

.field private blacklist mProximityDetectionSeekerDeviceIdentityKey:[B

.field private blacklist mWifiSsid:Landroid/net/wifi/WifiSsid;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBaseAkms(Landroid/net/wifi/rtt/PasnConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mBaseAkms:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCiphers(Landroid/net/wifi/rtt/PasnConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mCiphers:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPassword(Landroid/net/wifi/rtt/PasnConfig$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPassword:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPmk(Landroid/net/wifi/rtt/PasnConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPmk:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProximityDetectionSeekerDeviceIdentityKey(Landroid/net/wifi/rtt/PasnConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mProximityDetectionSeekerDeviceIdentityKey:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWifiSsid(Landroid/net/wifi/rtt/PasnConfig$Builder;)Landroid/net/wifi/WifiSsid;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    return-object p0
.end method

.method public constructor whitelist <init>(II)V
    .registers 4
    .param p1, "baseAkms"    # I
    .param p2, "ciphers"    # I

    .line 422
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 408
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPassword:Ljava/lang/String;

    .line 409
    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 410
    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPasnComebackCookie:[B

    .line 411
    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mProximityDetectionSeekerDeviceIdentityKey:[B

    .line 412
    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPmk:[B

    .line 423
    iput p1, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mBaseAkms:I

    .line 424
    iput p2, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mCiphers:I

    .line 425
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/rtt/PasnConfig;
    .registers 3

    .line 543
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mProximityDetectionSeekerDeviceIdentityKey:[B

    if-eqz v0, :cond_26

    .line 544
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPmk:[B

    if-nez v0, :cond_15

    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPassword:Ljava/lang/String;

    if-eqz v0, :cond_d

    goto :goto_15

    .line 545
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Either PMK or Password must be set if proximity detection device identity key is set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 549
    :cond_15
    :goto_15
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPassword:Ljava/lang/String;

    if-eqz v0, :cond_26

    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPmk:[B

    if-nez v0, :cond_1e

    goto :goto_26

    .line 550
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot set both PMK and password"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 554
    :cond_26
    :goto_26
    new-instance v0, Landroid/net/wifi/rtt/PasnConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/rtt/PasnConfig;-><init>(Landroid/net/wifi/rtt/PasnConfig$Builder;Landroid/net/wifi/rtt/PasnConfig-IA;)V

    return-object v0
.end method

.method public whitelist setPasnComebackCookie([B)Landroid/net/wifi/rtt/PasnConfig$Builder;
    .registers 5
    .param p1, "pasnComebackCookie"    # [B

    .line 529
    const-string v0, "PASN comeback cookie must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 530
    array-length v0, p1

    const/16 v1, 0xff

    if-gt v0, v1, :cond_10

    array-length v0, p1

    if-eqz v0, :cond_10

    .line 534
    iput-object p1, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPasnComebackCookie:[B

    .line 535
    return-object p0

    .line 531
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cookie with invalid length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setPassword(Ljava/lang/String;)Landroid/net/wifi/rtt/PasnConfig$Builder;
    .registers 3
    .param p1, "password"    # Ljava/lang/String;

    .line 438
    const-string v0, "Password must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 439
    iput-object p1, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPassword:Ljava/lang/String;

    .line 440
    return-object p0
.end method

.method public blacklist setPmk([B)Landroid/net/wifi/rtt/PasnConfig$Builder;
    .registers 4
    .param p1, "pmk"    # [B

    .line 483
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 486
    const-string v0, "PMK must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 487
    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_13

    .line 490
    iput-object p1, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPmk:[B

    .line 491
    return-object p0

    .line 488
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "PMK must be 32 bytes long."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 484
    :cond_1b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist setProximityDetectionSeekerDeviceIdentityKey([B)Landroid/net/wifi/rtt/PasnConfig$Builder;
    .registers 4
    .param p1, "seekerDevIK"    # [B

    .line 457
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 460
    const-string v0, "Seeker Device Identity Key must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 461
    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_13

    .line 465
    iput-object p1, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mProximityDetectionSeekerDeviceIdentityKey:[B

    .line 466
    return-object p0

    .line 462
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Seeker Device Identity Key must be 16 bytes long."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 458
    :cond_1b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setWifiSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/rtt/PasnConfig$Builder;
    .registers 3
    .param p1, "wifiSsid"    # Landroid/net/wifi/WifiSsid;

    .line 507
    const-string v0, "SSID must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 508
    iput-object p1, p0, Landroid/net/wifi/rtt/PasnConfig$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 509
    return-object p0
.end method
