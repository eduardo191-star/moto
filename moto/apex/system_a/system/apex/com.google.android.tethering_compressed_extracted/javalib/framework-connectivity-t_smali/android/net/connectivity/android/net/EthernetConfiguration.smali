.class public Landroid/net/connectivity/android/net/EthernetConfiguration;
.super Ljava/lang/Object;
.source "EthernetConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;,
        Landroid/net/connectivity/android/net/EthernetConfiguration$Persistence;,
        Landroid/net/connectivity/android/net/EthernetConfiguration$MeteredOverride;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/EthernetConfiguration;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist METERED_OVERRIDE_FORCE_METERED:I = 0x1

.field public static final blacklist METERED_OVERRIDE_FORCE_UNMETERED:I = 0x2

.field public static final blacklist METERED_OVERRIDE_NONE:I = 0x0

.field public static final blacklist PERSISTENCE_IS_PERSISTED:I = 0x1

.field public static final blacklist PERSISTENCE_NOT_PERSISTED:I


# instance fields
.field private final blacklist mIpConfiguration:Landroid/net/IpConfiguration;

.field private final blacklist mMeteredOverride:I

.field private final blacklist mNetworkCapabilities:Landroid/net/NetworkCapabilities;

.field private final blacklist mPersistence:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 234
    new-instance v0, Landroid/net/connectivity/android/net/EthernetConfiguration$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/EthernetConfiguration$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/EthernetConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;II)V
    .registers 5
    .param p1, "ipConfiguration"    # Landroid/net/IpConfiguration;
    .param p2, "capabilities"    # Landroid/net/NetworkCapabilities;
    .param p3, "meteredOverride"    # I
    .param p4, "persistence"    # I

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    .line 123
    iput-object p2, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 124
    iput p3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    .line 125
    iput p4, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    .line 126
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;IILandroid/net/connectivity/android/net/EthernetConfiguration-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/android/net/EthernetConfiguration;-><init>(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;II)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    const-class v0, Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/IpConfiguration;

    iput-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    .line 228
    const-class v0, Landroid/net/NetworkCapabilities;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkCapabilities;

    iput-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 229
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    .line 230
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    .line 231
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/connectivity/android/net/EthernetConfiguration-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/connectivity/android/net/EthernetConfiguration;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private blacklist getMeteredOverrideString()Ljava/lang/String;
    .registers 2

    .line 169
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    packed-switch v0, :pswitch_data_12

    .line 178
    const-string v0, "UNKNOWN"

    return-object v0

    .line 175
    :pswitch_8
    const-string v0, "FORCE_UNMETERED"

    return-object v0

    .line 173
    :pswitch_b
    const-string v0, "FORCE_METERED"

    return-object v0

    .line 171
    :pswitch_e
    const-string v0, "NONE"

    return-object v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private blacklist getPersistenceString()Ljava/lang/String;
    .registers 2

    .line 184
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    packed-switch v0, :pswitch_data_e

    .line 191
    const-string v0, "UNKNOWN"

    return-object v0

    .line 186
    :pswitch_8
    const-string v0, "IS_PERSISTED"

    return-object v0

    .line 188
    :pswitch_b
    const-string v0, "NOT_PERSISTED"

    return-object v0

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 250
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 197
    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    .line 198
    return v0

    .line 201
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/android/net/EthernetConfiguration;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 202
    return v2

    .line 205
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/connectivity/android/net/EthernetConfiguration;

    .line 206
    .local v1, "other":Landroid/net/connectivity/android/net/EthernetConfiguration;
    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    iget-object v4, v1, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v4, v1, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 207
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget v3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    iget v4, v1, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    if-ne v3, v4, :cond_2e

    iget v3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    iget v4, v1, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    if-ne v3, v4, :cond_2e

    goto :goto_2f

    :cond_2e
    move v0, v2

    .line 206
    :goto_2f
    return v0
.end method

.method public blacklist getIpConfiguration()Landroid/net/IpConfiguration;
    .registers 3

    .line 133
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_d

    :cond_6
    new-instance v0, Landroid/net/IpConfiguration;

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-direct {v0, v1}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    :goto_d
    return-object v0
.end method

.method public blacklist getMeteredOverride()I
    .registers 2

    .line 156
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    return v0
.end method

.method public blacklist getNetworkCapabilities()Landroid/net/NetworkCapabilities;
    .registers 3

    .line 142
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_d

    :cond_6
    new-instance v0, Landroid/net/NetworkCapabilities;

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    :goto_d
    return-object v0
.end method

.method public blacklist getPersistence()I
    .registers 2

    .line 149
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 214
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    iget v2, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IP configurations: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Network capabilities: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Metered override: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 163
    invoke-direct {p0}, Landroid/net/connectivity/android/net/EthernetConfiguration;->getMeteredOverrideString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Is persisted: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 164
    invoke-direct {p0}, Landroid/net/connectivity/android/net/EthernetConfiguration;->getPersistenceString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 161
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 220
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 221
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 222
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mMeteredOverride:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 223
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration;->mPersistence:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 224
    return-void
.end method
