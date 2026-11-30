.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;
.super Ljava/lang/Object;
.source "QosPolicyClassifierParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public classifierParamMask:I

.field public domainName:Ljava/lang/String;

.field public dscp:B

.field public dstIp:[B

.field public dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

.field public flowLabelIpv6:[B

.field public ipVersion:B

.field public protocolNextHdr:B

.field public srcIp:[B

.field public srcPort:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcPort:I

    .line 47
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dscp:B

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 122
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 123
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 117
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_f7

    .line 87
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 111
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 109
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->ipVersion:B

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 109
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 90
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->classifierParamMask:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 109
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 92
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcIp:[B

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 109
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 94
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstIp:[B

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 109
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcPort:I

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 109
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_8a
    :try_start_8a
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_98
    .catchall {:try_start_8a .. :try_end_98} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a0

    goto/16 :goto_18

    .line 109
    :cond_a0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 100
    :cond_a4
    :try_start_a4
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->protocolNextHdr:B

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ae
    .catchall {:try_start_a4 .. :try_end_ae} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ba

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b6

    goto/16 :goto_18

    .line 109
    :cond_b6
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 102
    :cond_ba
    :try_start_ba
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->flowLabelIpv6:[B

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c4
    .catchall {:try_start_ba .. :try_end_c4} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_cc

    goto/16 :goto_18

    .line 109
    :cond_cc
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 104
    :cond_d0
    :try_start_d0
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->domainName:Ljava/lang/String;

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_da
    .catchall {:try_start_d0 .. :try_end_da} :catchall_f5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e2

    goto/16 :goto_18

    .line 109
    :cond_e2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 106
    :cond_e6
    :try_start_e6
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dscp:B
    :try_end_ec
    .catchall {:try_start_e6 .. :try_end_ec} :catchall_f5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f1

    goto/16 :goto_18

    .line 109
    :cond_f1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_f5
    move-exception p0

    goto :goto_ff

    .line 86
    :cond_f7
    :try_start_f7
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_ff
    .catchall {:try_start_f7 .. :try_end_ff} :catchall_f5

    :goto_ff
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_106

    .line 109
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_106
    add-int/2addr v0, v1

    .line 111
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 112
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 65
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 66
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->ipVersion:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 67
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->classifierParamMask:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 68
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcIp:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 69
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstIp:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 70
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcPort:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 72
    iget-byte p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->protocolNextHdr:B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 73
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->flowLabelIpv6:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 74
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->domainName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 75
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dscp:B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByte(B)V

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 77
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 78
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
