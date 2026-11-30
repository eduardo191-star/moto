.class public final Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
.super Ljava/lang/Object;
.source "ProximityDetectionCharacteristics.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist KEY_BOOLEAN_80211MC_BASED_ISTA_ROLE:Ljava/lang/String; = "key_80211mc_based_ista_role"

.field public static final blacklist KEY_BOOLEAN_80211MC_BASED_RANGING_SUPPORTED:Ljava/lang/String; = "key_80211mc_based_ranging_supported"

.field public static final blacklist KEY_BOOLEAN_80211MC_BASED_RSTA_ROLE:Ljava/lang/String; = "key_80211mc_based_rsta_role"

.field public static final blacklist KEY_BOOLEAN_AUTHENTICATED_PASN:Ljava/lang/String; = "key_authenticated_pasn"

.field public static final blacklist KEY_BOOLEAN_CONCURRENT_ISTA_RSTA_OPERATION_SUPPORTED:Ljava/lang/String; = "key_concurrent_ista_rsta_operation_supported"

.field public static final blacklist KEY_BOOLEAN_NTB_ISTA_ROLE:Ljava/lang/String; = "key_ntb_based_ista_role"

.field public static final blacklist KEY_BOOLEAN_NTB_NON_SECURE_HE_LTF_RANGING_SUPPORTED:Ljava/lang/String; = "key_ntb_non_secure_he_ltf_ranging_supported"

.field public static final blacklist KEY_BOOLEAN_NTB_RSTA_ROLE:Ljava/lang/String; = "key_ntb_rsta_role"

.field public static final blacklist KEY_BOOLEAN_NTB_SECURE_HE_LTF_RANGING_SUPPORTED:Ljava/lang/String; = "key_ntb_secure_he_ltf_ranging_supported"

.field public static final blacklist KEY_BOOLEAN_UNAUTHENTICATED_PASN:Ljava/lang/String; = "key_unauthenticated_pasn"

.field public static final blacklist KEY_INT_MAX_NUM_CONTINUOUS_RANGING_ADVERTISER_SESSIONS:Ljava/lang/String; = "key_max_num_continuous_ranging_advertiser_session"

.field public static final blacklist KEY_INT_MAX_NUM_CONTINUOUS_RANGING_SEEKER_SESSIONS:Ljava/lang/String; = "key_max_num_continuous_ranging_seeker_session"

.field public static final blacklist KEY_INT_MAX_SUPPORTED_PACKET_WIDTH_80211MC_BASED:Ljava/lang/String; = "key_max_supported_packet_width_80211mc_based"

.field public static final blacklist KEY_INT_MAX_SUPPORTED_PACKET_WIDTH_NTB:Ljava/lang/String; = "key_max_supported_packet_width_ntb"

.field public static final blacklist KEY_INT_MAX_SUPPORTED_PREAMBLE_80211MC_BASED:Ljava/lang/String; = "key_max_supported_preamble_80211mc_based"

.field public static final blacklist KEY_INT_MAX_SUPPORTED_PREAMBLE_NTB:Ljava/lang/String; = "key_max_supported_preamble_ntb"

.field public static final blacklist KEY_INT_MIN_ALLOWED_RANGING_INTERVAL_80211MC_MS:Ljava/lang/String; = "key_min_min_allowed_ranging_interval_80211mc"

.field public static final blacklist KEY_INT_MIN_ALLOWED_RANGING_INTERVAL_NTB_MS:Ljava/lang/String; = "key_min_min_allowed_ranging_interval_NTB"

.field public static final blacklist KEY_STRING_PROXIMITY_DETECTION_DEVICE_NAME:Ljava/lang/String; = "key_proximity_detection_device_name"


# instance fields
.field private final blacklist mCharacteristics:Landroid/os/Bundle;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 53
    new-instance v0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics$1;

    invoke-direct {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics$1;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "characteristics"    # Landroid/os/Bundle;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    .line 46
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    .line 50
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/wifi/rtt/ProximityDetectionCharacteristics-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 315
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getMaxNumContinuousRangingAdvertiserSessions()I
    .registers 3

    .line 141
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_max_num_continuous_ranging_advertiser_session"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMaxNumContinuousRangingSeekerSessions()I
    .registers 3

    .line 131
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_max_num_continuous_ranging_seeker_session"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMaxSupportedPacketWidth80211mcBased()I
    .registers 3

    .line 259
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_max_supported_packet_width_80211mc_based"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMaxSupportedPacketWidthNtb()I
    .registers 3

    .line 277
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_max_supported_packet_width_ntb"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMaxSupportedPreamble80211mcBased()I
    .registers 3

    .line 268
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_max_supported_preamble_80211mc_based"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMaxSupportedPreambleNtb()I
    .registers 3

    .line 286
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_max_supported_preamble_ntb"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMinAllowedRangingInterval80211mcMillis()I
    .registers 3

    .line 160
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_min_min_allowed_ranging_interval_80211mc"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getMinAllowedRangingIntervalNtbMillis()I
    .registers 3

    .line 169
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_min_min_allowed_ranging_interval_NTB"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist getProximityDetectionDeviceName()Ljava/lang/String;
    .registers 3

    .line 179
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_proximity_detection_device_name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist is80211mcBasedIstaRoleSupported()Z
    .registers 3

    .line 219
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_80211mc_based_ista_role"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist is80211mcBasedRangingSupported()Z
    .registers 3

    .line 188
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_80211mc_based_ranging_supported"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist is80211mcBasedRstaRoleSupported()Z
    .registers 3

    .line 229
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_80211mc_based_rsta_role"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isAuthenticatedPasnModeSupported()Z
    .registers 3

    .line 309
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_authenticated_pasn"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isConcurrentIstaRstaOperationSupported()Z
    .registers 3

    .line 150
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_concurrent_ista_rsta_operation_supported"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isNtbIstaRoleSupported()Z
    .registers 3

    .line 239
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_ntb_based_ista_role"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isNtbNonSecureLtfRangingSupported()Z
    .registers 3

    .line 208
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_ntb_non_secure_he_ltf_ranging_supported"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isNtbRstaRoleSupported()Z
    .registers 3

    .line 249
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_ntb_rsta_role"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isNtbSecureLtfRangingSupported()Z
    .registers 3

    .line 198
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_ntb_secure_he_ltf_ranging_supported"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isUnauthenticatedPasnModeSupported()Z
    .registers 3

    .line 297
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    const-string v1, "key_unauthenticated_pasn"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 327
    iget-object v0, p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->mCharacteristics:Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 328
    return-void
.end method
