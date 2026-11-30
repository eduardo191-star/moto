.class public final Landroid/net/connectivity/android/net/EthernetPortState;
.super Ljava/lang/Object;
.source "EthernetPortState.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/EthernetPortState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

.field private final blacklist mInterfaceIndex:I

.field private final blacklist mInterfaceName:Ljava/lang/String;

.field private final blacklist mMacAddress:Landroid/net/MacAddress;

.field private final blacklist mRole:I

.field private final blacklist mState:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 188
    new-instance v0, Landroid/net/connectivity/android/net/EthernetPortState$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/EthernetPortState$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/EthernetPortState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Landroid/net/MacAddress;ILandroid/net/connectivity/android/net/EthernetConfiguration;II)V
    .registers 9
    .param p1, "interfaceName"    # Ljava/lang/String;
    .param p2, "macAddress"    # Landroid/net/MacAddress;
    .param p3, "interfaceIndex"    # I
    .param p4, "config"    # Landroid/net/connectivity/android/net/EthernetConfiguration;
    .param p5, "role"    # I
    .param p6, "state"    # I

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p5, v1, :cond_14

    if-eq p5, v0, :cond_14

    if-nez p5, :cond_c

    goto :goto_14

    .line 61
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Interface role is not valid, should be one of {EthernetManager.ROLE_SERVER, EthernetManager.ROLE_CLIENT, EthernetManager.ROLE_NONE}."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_14
    :goto_14
    iput p5, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    .line 67
    if-eqz p6, :cond_25

    if-eq p6, v1, :cond_25

    if-ne p6, v0, :cond_1d

    goto :goto_25

    .line 69
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Interface state is not valid, should be one of {EthernetManager.STATE_ABSENT, EthernetManager.STATE_LINK_DOWN, EthernetManager.STATE_LINK_UP}."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 73
    :cond_25
    :goto_25
    iput p6, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    .line 75
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3d

    if-eqz p2, :cond_3d

    if-lez p3, :cond_3d

    .line 79
    iput-object p1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    .line 80
    iput-object p2, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    .line 81
    iput p3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    .line 83
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    iput-object p4, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    .line 85
    return-void

    .line 76
    :cond_3d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "All of interface name, MAC address and interface index need to be valid."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 213
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 159
    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    .line 160
    return v0

    .line 163
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/android/net/EthernetPortState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 164
    return v2

    .line 167
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/connectivity/android/net/EthernetPortState;

    .line 168
    .local v1, "other":Landroid/net/connectivity/android/net/EthernetPortState;
    iget v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    iget v4, v1, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    if-ne v3, v4, :cond_3e

    iget v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    iget v4, v1, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    if-ne v3, v4, :cond_3e

    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    iget-object v4, v1, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    .line 170
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    iget-object v4, v1, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    .line 171
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    iget-object v4, v1, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    .line 172
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    iget v4, v1, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    if-ne v3, v4, :cond_3e

    goto :goto_3f

    :cond_3e
    move v0, v2

    .line 168
    :goto_3f
    return v0
.end method

.method public blacklist getConfiguration()Landroid/net/connectivity/android/net/EthernetConfiguration;
    .registers 2

    .line 133
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    return-object v0
.end method

.method public blacklist getInterfaceIndex()I
    .registers 2

    .line 128
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    return v0
.end method

.method public blacklist getInterfaceName()Ljava/lang/String;
    .registers 2

    .line 118
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 123
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    return-object v0
.end method

.method public blacklist getMeteredConfiguration()Z
    .registers 3

    .line 112
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/EthernetConfiguration;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 113
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    .line 112
    return v0
.end method

.method public blacklist getNetworkSpecifier()Landroid/net/NetworkSpecifier;
    .registers 4

    .line 138
    new-instance v0, Landroid/net/EthernetNetworkSpecifier;

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    invoke-direct {v0, v1, v2}, Landroid/net/EthernetNetworkSpecifier;-><init>(Ljava/lang/String;Landroid/net/MacAddress;)V

    return-object v0
.end method

.method public blacklist getRole()I
    .registers 2

    .line 93
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    return v0
.end method

.method public blacklist getState()I
    .registers 2

    .line 103
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 8

    .line 153
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    iget-object v4, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    iget-object v5, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    .line 154
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 153
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Role:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", State:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Configurations: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Interface name:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", MAC address:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    .line 147
    invoke-static {v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Interface index:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 143
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 179
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 180
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 181
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mConfig:Landroid/net/connectivity/android/net/EthernetConfiguration;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 182
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 184
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetPortState;->mInterfaceIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 185
    return-void
.end method
