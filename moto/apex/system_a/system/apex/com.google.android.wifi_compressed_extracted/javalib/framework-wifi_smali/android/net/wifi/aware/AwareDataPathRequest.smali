.class public final Landroid/net/wifi/aware/AwareDataPathRequest;
.super Ljava/lang/Object;
.source "AwareDataPathRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/aware/AwareDataPathRequest$Builder;,
        Landroid/net/wifi/aware/AwareDataPathRequest$DataPathConnectionFailureReason;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/aware/AwareDataPathRequest;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist DATA_PATH_CONNECTION_FAILURE_REASON_INTERNAL_FAILURE:I = 0x5

.field public static final blacklist DATA_PATH_CONNECTION_FAILURE_REASON_NO_RESOURCE:I = 0x1

.field public static final blacklist DATA_PATH_CONNECTION_FAILURE_REASON_PEER_NOT_FOUND:I = 0x2

.field public static final blacklist DATA_PATH_CONNECTION_FAILURE_REASON_REJECT_BY_PEER:I = 0x3

.field public static final blacklist DATA_PATH_CONNECTION_FAILURE_REASON_TIME_OUT:I = 0x4


# instance fields
.field private final blacklist mPort:I

.field private final blacklist mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

.field private final blacklist mTransportProtocol:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 113
    new-instance v0, Landroid/net/wifi/aware/AwareDataPathRequest$1;

    invoke-direct {v0}, Landroid/net/wifi/aware/AwareDataPathRequest$1;-><init>()V

    sput-object v0, Landroid/net/wifi/aware/AwareDataPathRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(IILandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V
    .registers 4
    .param p1, "port"    # I
    .param p2, "transportProtocol"    # I
    .param p3, "securityConfig"    # Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput p1, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    .line 103
    iput p2, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    .line 104
    iput-object p3, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 105
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    .line 110
    const-class v0, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    iput-object v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 111
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/wifi/aware/AwareDataPathRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/aware/AwareDataPathRequest;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 157
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 182
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 183
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2e

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_2e

    .line 184
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 185
    .local v2, "that":Landroid/net/wifi/aware/AwareDataPathRequest;
    iget v3, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    iget v4, v2, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    if-ne v3, v4, :cond_2c

    iget v3, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    iget v4, v2, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    if-ne v3, v4, :cond_2c

    iget-object v3, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    iget-object v4, v2, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 188
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v1

    .line 185
    :goto_2d
    return v0

    .line 183
    .end local v2    # "that":Landroid/net/wifi/aware/AwareDataPathRequest;
    :cond_2e
    :goto_2e
    return v1
.end method

.method public blacklist getDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;
    .registers 2

    .line 131
    iget-object v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    return-object v0
.end method

.method public blacklist getPort()I
    .registers 2

    .line 141
    iget v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    return v0
.end method

.method public blacklist getTransportProtocol()I
    .registers 2

    .line 152
    iget v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 177
    iget v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AwareDataPathRequest{mPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTransportProtocol="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSecurityConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 162
    iget v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 163
    iget v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mTransportProtocol:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 164
    iget-object v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 165
    return-void
.end method
