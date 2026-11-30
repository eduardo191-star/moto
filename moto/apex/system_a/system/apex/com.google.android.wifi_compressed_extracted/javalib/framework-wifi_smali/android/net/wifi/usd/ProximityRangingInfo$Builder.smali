.class public final Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
.super Ljava/lang/Object;
.source "ProximityRangingInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/usd/ProximityRangingInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDeviceName:Ljava/lang/String;

.field private blacklist mIs6GHzSupported:Z

.field private blacklist mIs80211mcBasedIstaRoleSupported:Z

.field private blacklist mIs80211mcBasedRangingSupported:Z

.field private blacklist mIs80211mcBasedRstaRoleSupported:Z

.field private blacklist mIsAuthenticatedPasnModeSupported:Z

.field private blacklist mIsNtbIstaRoleSupported:Z

.field private blacklist mIsNtbNonSecureLtfRangingSupported:Z

.field private blacklist mIsNtbRstaRoleSupported:Z

.field private blacklist mIsNtbSecureLtfRangingSupported:Z

.field private blacklist mIsUnauthenticatedPasnModeSupported:Z

.field private blacklist mMaxSupportedPacketWidth80211mcBased:I

.field private blacklist mMaxSupportedPacketWidthNtb:I

.field private blacklist mMaxSupportedPreamble80211mcBased:I

.field private blacklist mMaxSupportedPreambleNtb:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDeviceName(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mDeviceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs6GHzSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs6GHzSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211mcBasedIstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedIstaRoleSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211mcBasedRangingSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedRangingSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211mcBasedRstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedRstaRoleSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsAuthenticatedPasnModeSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsAuthenticatedPasnModeSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNtbIstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbIstaRoleSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNtbNonSecureLtfRangingSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbNonSecureLtfRangingSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNtbRstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbRstaRoleSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNtbSecureLtfRangingSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbSecureLtfRangingSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsUnauthenticatedPasnModeSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsUnauthenticatedPasnModeSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSupportedPacketWidth80211mcBased(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPacketWidth80211mcBased:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSupportedPacketWidthNtb(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPacketWidthNtb:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSupportedPreamble80211mcBased(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPreamble80211mcBased:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSupportedPreambleNtb(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPreambleNtb:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 352
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 329
    const-string v0, ""

    iput-object v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mDeviceName:Ljava/lang/String;

    .line 330
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedRangingSupported:Z

    .line 331
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbNonSecureLtfRangingSupported:Z

    .line 332
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbSecureLtfRangingSupported:Z

    .line 333
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsUnauthenticatedPasnModeSupported:Z

    .line 334
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsAuthenticatedPasnModeSupported:Z

    .line 335
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedIstaRoleSupported:Z

    .line 336
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedRstaRoleSupported:Z

    .line 337
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbIstaRoleSupported:Z

    .line 338
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbRstaRoleSupported:Z

    .line 339
    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPacketWidth80211mcBased:I

    .line 341
    const/4 v1, 0x1

    iput v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPreamble80211mcBased:I

    .line 343
    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPacketWidthNtb:I

    .line 345
    iput v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPreambleNtb:I

    .line 347
    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs6GHzSupported:Z

    .line 353
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/wifi/usd/ProximityRangingInfo;
    .registers 3

    .line 468
    new-instance v0, Landroid/net/wifi/usd/ProximityRangingInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/usd/ProximityRangingInfo;-><init>(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;Landroid/net/wifi/usd/ProximityRangingInfo-IA;)V

    return-object v0
.end method

.method public blacklist set6GHzSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 458
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs6GHzSupported:Z

    .line 459
    return-object p0
.end method

.method public blacklist set80211mcBasedIstaRoleSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 400
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedIstaRoleSupported:Z

    .line 401
    return-object p0
.end method

.method public blacklist set80211mcBasedRangingSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 365
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedRangingSupported:Z

    .line 366
    return-object p0
.end method

.method public blacklist set80211mcBasedRstaRoleSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 407
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIs80211mcBasedRstaRoleSupported:Z

    .line 408
    return-object p0
.end method

.method public blacklist setAuthenticatedPasnModeSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 393
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsAuthenticatedPasnModeSupported:Z

    .line 394
    return-object p0
.end method

.method public blacklist setDeviceName(Ljava/lang/String;)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "deviceName"    # Ljava/lang/String;

    .line 358
    iput-object p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mDeviceName:Ljava/lang/String;

    .line 359
    return-object p0
.end method

.method public blacklist setMaxSupportedPacketWidth80211mcBased(I)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "width"    # I

    .line 429
    iput p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPacketWidth80211mcBased:I

    .line 430
    return-object p0
.end method

.method public blacklist setMaxSupportedPacketWidthNtb(I)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "width"    # I

    .line 444
    iput p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPacketWidthNtb:I

    .line 445
    return-object p0
.end method

.method public blacklist setMaxSupportedPreamble80211mcBased(I)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "preamble"    # I

    .line 437
    iput p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPreamble80211mcBased:I

    .line 438
    return-object p0
.end method

.method public blacklist setMaxSupportedPreambleNtb(I)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "preamble"    # I

    .line 451
    iput p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mMaxSupportedPreambleNtb:I

    .line 452
    return-object p0
.end method

.method public blacklist setNtbIstaRoleSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 414
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbIstaRoleSupported:Z

    .line 415
    return-object p0
.end method

.method public blacklist setNtbNonSecureLtfRangingSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 372
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbNonSecureLtfRangingSupported:Z

    .line 373
    return-object p0
.end method

.method public blacklist setNtbRstaRoleSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 421
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbRstaRoleSupported:Z

    .line 422
    return-object p0
.end method

.method public blacklist setNtbSecureLtfRangingSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 379
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsNtbSecureLtfRangingSupported:Z

    .line 380
    return-object p0
.end method

.method public blacklist setUnauthenticatedPasnModeSupported(Z)Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    .registers 2
    .param p1, "supported"    # Z

    .line 386
    iput-boolean p1, p0, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->mIsUnauthenticatedPasnModeSupported:Z

    .line 387
    return-object p0
.end method
