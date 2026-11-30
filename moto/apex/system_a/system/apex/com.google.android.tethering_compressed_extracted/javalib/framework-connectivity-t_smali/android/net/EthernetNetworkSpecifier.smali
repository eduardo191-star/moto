.class public final Landroid/net/EthernetNetworkSpecifier;
.super Landroid/net/NetworkSpecifier;
.source "EthernetNetworkSpecifier.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/EthernetNetworkSpecifier;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mInterfaceName:Ljava/lang/String;

.field private final blacklist mMacAddress:Landroid/net/MacAddress;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 142
    new-instance v0, Landroid/net/EthernetNetworkSpecifier$1;

    invoke-direct {v0}, Landroid/net/EthernetNetworkSpecifier$1;-><init>()V

    sput-object v0, Landroid/net/EthernetNetworkSpecifier;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "interfaceName"    # Ljava/lang/String;

    .line 48
    invoke-direct {p0}, Landroid/net/NetworkSpecifier;-><init>()V

    .line 49
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 52
    iput-object p1, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    .line 53
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    .line 54
    return-void

    .line 50
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Interface name cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Landroid/net/MacAddress;)V
    .registers 5
    .param p1, "interfaceName"    # Ljava/lang/String;
    .param p2, "macAddress"    # Landroid/net/MacAddress;

    .line 64
    invoke-direct {p0}, Landroid/net/NetworkSpecifier;-><init>()V

    .line 65
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    if-eqz p2, :cond_c

    goto :goto_14

    .line 66
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Either interface name or MAC address needs to be valid."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_14
    :goto_14
    iput-object p1, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    .line 71
    return-void
.end method


# virtual methods
.method public whitelist canBeSatisfiedBy(Landroid/net/NetworkSpecifier;)Z
    .registers 6
    .param p1, "other"    # Landroid/net/NetworkSpecifier;

    .line 99
    instance-of v0, p1, Landroid/net/EthernetNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 100
    :cond_6
    move-object v0, p1

    check-cast v0, Landroid/net/EthernetNetworkSpecifier;

    .line 102
    .local v0, "rhs":Landroid/net/EthernetNetworkSpecifier;
    iget-object v2, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    if-eqz v2, :cond_18

    iget-object v2, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    iget-object v3, v0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    .line 103
    return v1

    .line 106
    :cond_18
    iget-object v2, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    if-eqz v2, :cond_27

    iget-object v2, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    iget-object v3, v0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    invoke-virtual {v2, v3}, Landroid/net/MacAddress;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 107
    return v1

    .line 109
    :cond_27
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 133
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 114
    instance-of v0, p1, Landroid/net/EthernetNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 115
    :cond_6
    move-object v0, p1

    check-cast v0, Landroid/net/EthernetNetworkSpecifier;

    .line 116
    .local v0, "rhs":Landroid/net/EthernetNetworkSpecifier;
    iget-object v2, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    iget-object v3, v0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-object v2, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    iget-object v3, v0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    .line 117
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    nop

    .line 116
    :goto_20
    return v1
.end method

.method public whitelist getInterfaceName()Ljava/lang/String;
    .registers 2

    .line 78
    iget-object v0, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 87
    iget-object v0, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 122
    iget-object v0, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    iget-object v1, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EthernetNetworkSpecifier ( interface name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", MAC address: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    .line 128
    invoke-static {v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 127
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 138
    iget-object v0, p0, Landroid/net/EthernetNetworkSpecifier;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Landroid/net/EthernetNetworkSpecifier;->mMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 140
    return-void
.end method
