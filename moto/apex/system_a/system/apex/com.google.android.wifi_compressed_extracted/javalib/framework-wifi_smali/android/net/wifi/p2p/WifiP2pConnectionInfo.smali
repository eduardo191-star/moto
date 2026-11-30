.class public final Landroid/net/wifi/p2p/WifiP2pConnectionInfo;
.super Ljava/lang/Object;
.source "WifiP2pConnectionInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/p2p/WifiP2pConnectionInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist UNSPECIFIED:I


# instance fields
.field private final blacklist mChannelWidth:I

.field private final blacklist mRxNss:I

.field private final blacklist mTxNss:I

.field private final blacklist mWifiStandard:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 81
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$1;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$1;-><init>()V

    sput-object v0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IIII)V
    .registers 5
    .param p1, "wifiStandard"    # I
    .param p2, "channelWidth"    # I
    .param p3, "txNss"    # I
    .param p4, "rxNss"    # I

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    .line 59
    iput p2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    .line 60
    iput p3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    .line 61
    iput p4, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    .line 62
    return-void
.end method

.method synthetic constructor blacklist <init>(IIIILandroid/net/wifi/p2p/WifiP2pConnectionInfo-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;-><init>(IIII)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/wifi/p2p/WifiP2pConnectionInfo;)V
    .registers 3
    .param p1, "source"    # Landroid/net/wifi/p2p/WifiP2pConnectionInfo;

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iget v0, p1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    .line 68
    iget v0, p1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    .line 69
    iget v0, p1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    .line 70
    iget v0, p1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    .line 71
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    .line 78
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/wifi/p2p/WifiP2pConnectionInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 104
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 161
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 162
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 163
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;

    .line 164
    .local v1, "that":Landroid/net/wifi/p2p/WifiP2pConnectionInfo;
    iget v3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    if-ne v3, v4, :cond_26

    iget v3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    if-ne v3, v4, :cond_26

    iget v3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    if-ne v3, v4, :cond_26

    iget v3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    if-ne v3, v4, :cond_26

    goto :goto_27

    :cond_26
    move v0, v2

    :goto_27
    return v0
.end method

.method public blacklist getChannelWidth()I
    .registers 2

    .line 124
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    return v0
.end method

.method public blacklist getRxNss()I
    .registers 2

    .line 146
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    return v0
.end method

.method public blacklist getTxNss()I
    .registers 2

    .line 135
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    return v0
.end method

.method public blacklist getWifiStandard()I
    .registers 2

    .line 114
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 172
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiP2pConnectionInfo:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 152
    .local v0, "sbuf":Ljava/lang/StringBuilder;
    const-string v1, "\n wifiStandard: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 153
    const-string v1, "\n channelWidth: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 154
    const-string v1, "\n txNss: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 155
    const-string v1, "\n rxNss: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 156
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 96
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mWifiStandard:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mChannelWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mTxNss:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 99
    iget v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;->mRxNss:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    return-void
.end method
