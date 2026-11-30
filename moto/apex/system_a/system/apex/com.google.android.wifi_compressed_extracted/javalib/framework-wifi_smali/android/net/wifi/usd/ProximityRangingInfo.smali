.class public final Landroid/net/wifi/usd/ProximityRangingInfo;
.super Ljava/lang/Object;
.source "ProximityRangingInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/usd/ProximityRangingInfo$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/usd/ProximityRangingInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDeviceName:Ljava/lang/String;

.field private final blacklist mIs6GHzSupported:Z

.field private final blacklist mIs80211mcBasedIstaRoleSupported:Z

.field private final blacklist mIs80211mcBasedRangingSupported:Z

.field private final blacklist mIs80211mcBasedRstaRoleSupported:Z

.field private final blacklist mIsAuthenticatedPasnModeSupported:Z

.field private final blacklist mIsNtbIstaRoleSupported:Z

.field private final blacklist mIsNtbNonSecureLtfRangingSupported:Z

.field private final blacklist mIsNtbRstaRoleSupported:Z

.field private final blacklist mIsNtbSecureLtfRangingSupported:Z

.field private final blacklist mIsUnauthenticatedPasnModeSupported:Z

.field private final blacklist mMaxSupportedPacketWidth80211mcBased:I

.field private final blacklist mMaxSupportedPacketWidthNtb:I

.field private final blacklist mMaxSupportedPreamble80211mcBased:I

.field private final blacklist mMaxSupportedPreambleNtb:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 255
    new-instance v0, Landroid/net/wifi/usd/ProximityRangingInfo$1;

    invoke-direct {v0}, Landroid/net/wifi/usd/ProximityRangingInfo$1;-><init>()V

    sput-object v0, Landroid/net/wifi/usd/ProximityRangingInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/net/wifi/usd/ProximityRangingInfo$Builder;

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmDeviceName(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    .line 62
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIs80211mcBasedRangingSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    .line 63
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIsNtbNonSecureLtfRangingSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    .line 64
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIsNtbSecureLtfRangingSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    .line 65
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIsUnauthenticatedPasnModeSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    .line 66
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIsAuthenticatedPasnModeSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    .line 67
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIs80211mcBasedIstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    .line 68
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIs80211mcBasedRstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    .line 69
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIsNtbIstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    .line 70
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIsNtbRstaRoleSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    .line 71
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmMaxSupportedPacketWidth80211mcBased(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    .line 72
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmMaxSupportedPreamble80211mcBased(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    .line 73
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmMaxSupportedPacketWidthNtb(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    .line 74
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmMaxSupportedPreambleNtb(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    .line 75
    invoke-static {p1}, Landroid/net/wifi/usd/ProximityRangingInfo$Builder;->-$$Nest$fgetmIs6GHzSupported(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    .line 76
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;Landroid/net/wifi/usd/ProximityRangingInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/usd/ProximityRangingInfo;-><init>(Landroid/net/wifi/usd/ProximityRangingInfo$Builder;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    .line 239
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    .line 240
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    .line 241
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    .line 242
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    .line 243
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    .line 244
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    .line 245
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    .line 247
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    .line 248
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    .line 249
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    .line 250
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    .line 251
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    .line 252
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    .line 253
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/wifi/usd/ProximityRangingInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/usd/ProximityRangingInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 215
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 270
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 271
    return v0

    .line 273
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/usd/ProximityRangingInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_6d

    move-object v1, p1

    check-cast v1, Landroid/net/wifi/usd/ProximityRangingInfo;

    .line 276
    .local v1, "that":Landroid/net/wifi/usd/ProximityRangingInfo;
    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    if-ne v3, v4, :cond_6b

    iget v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    iget v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    if-ne v3, v4, :cond_6b

    iget v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    iget v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    if-ne v3, v4, :cond_6b

    iget v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    iget v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    if-ne v3, v4, :cond_6b

    iget v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    iget v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    if-ne v3, v4, :cond_6b

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    if-ne v3, v4, :cond_6b

    iget-object v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    iget-object v4, v1, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    .line 290
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    goto :goto_6c

    :cond_6b
    move v0, v2

    .line 276
    :goto_6c
    return v0

    .line 274
    .end local v1    # "that":Landroid/net/wifi/usd/ProximityRangingInfo;
    :cond_6d
    return v2
.end method

.method public blacklist getDeviceName()Ljava/lang/String;
    .registers 2

    .line 83
    iget-object v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMaxSupportedPacketWidth80211mcBased()I
    .registers 2

    .line 154
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    return v0
.end method

.method public blacklist getMaxSupportedPacketWidthNtb()I
    .registers 2

    .line 172
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    return v0
.end method

.method public blacklist getMaxSupportedPreamble80211mcBased()I
    .registers 2

    .line 163
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    return v0
.end method

.method public blacklist getMaxSupportedPreambleNtb()I
    .registers 2

    .line 181
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 16

    .line 295
    iget-object v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    .line 296
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-boolean v4, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    .line 297
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget-boolean v5, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-boolean v6, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    .line 298
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-boolean v7, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget-boolean v8, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    .line 299
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-boolean v9, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget v10, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    .line 300
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v11, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget v12, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    .line 301
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v13, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-boolean v14, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    filled-new-array/range {v0 .. v14}, [Ljava/lang/Object;

    move-result-object v0

    .line 295
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist is6GHzSupported()Z
    .registers 2

    .line 210
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    return v0
.end method

.method public blacklist is80211mcBasedIstaRoleSupported()Z
    .registers 2

    .line 118
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    return v0
.end method

.method public blacklist is80211mcBasedRangingSupported()Z
    .registers 2

    .line 91
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    return v0
.end method

.method public blacklist is80211mcBasedRstaRoleSupported()Z
    .registers 2

    .line 127
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    return v0
.end method

.method public blacklist isAuthenticatedPasnModeSupported()Z
    .registers 2

    .line 202
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    return v0
.end method

.method public blacklist isNtbIstaRoleSupported()Z
    .registers 2

    .line 136
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    return v0
.end method

.method public blacklist isNtbNonSecureLtfRangingSupported()Z
    .registers 2

    .line 108
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    return v0
.end method

.method public blacklist isNtbRstaRoleSupported()Z
    .registers 2

    .line 145
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    return v0
.end method

.method public blacklist isNtbSecureLtfRangingSupported()Z
    .registers 2

    .line 99
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    return v0
.end method

.method public blacklist isUnauthenticatedPasnModeSupported()Z
    .registers 2

    .line 191
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProximityRangingInfo{mDeviceName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIs80211mcBasedRangingSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsNtbNonSecureLtfRangingSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsNtbSecureLtfRangingSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsUnauthenticatedPasnModeSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsAuthenticatedPasnModeSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIs80211mcBasedIstaRoleSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIs80211mcBasedRstaRoleSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsNtbIstaRoleSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsNtbRstaRoleSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMaxSupportedPacketWidth80211mcBased="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMaxSupportedPreamble80211mcBased="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMaxSupportedPacketWidthNtb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMaxSupportedPreambleNtb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIs6GHzSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 220
    iget-object v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mDeviceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 221
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRangingSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 222
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbNonSecureLtfRangingSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 223
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbSecureLtfRangingSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 224
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsUnauthenticatedPasnModeSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 225
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsAuthenticatedPasnModeSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 226
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedIstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 227
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs80211mcBasedRstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 228
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbIstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 229
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIsNtbRstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 230
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidth80211mcBased:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 231
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreamble80211mcBased:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPacketWidthNtb:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    iget v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mMaxSupportedPreambleNtb:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 234
    iget-boolean v0, p0, Landroid/net/wifi/usd/ProximityRangingInfo;->mIs6GHzSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 235
    return-void
.end method
