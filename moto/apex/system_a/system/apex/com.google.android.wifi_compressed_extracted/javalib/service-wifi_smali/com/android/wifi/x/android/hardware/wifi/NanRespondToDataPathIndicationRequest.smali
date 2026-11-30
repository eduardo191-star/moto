.class public Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;
.super Ljava/lang/Object;
.source "NanRespondToDataPathIndicationRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public acceptRequest:Z

.field public appInfo:[B

.field public discoverySessionId:B

.field public ifaceName:Ljava/lang/String;

.field public ndpInstanceId:I

.field public securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

.field public serviceNameOutOfBand:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 53
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->acceptRequest:Z

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ndpInstanceId:I

    .line 50
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->discoverySessionId:B

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 116
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 117
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 111
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->describeContents(Ljava/lang/Object;)I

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

    if-lt v1, v2, :cond_b5

    .line 87
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 105
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 103
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->acceptRequest:Z

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 103
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 90
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ndpInstanceId:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 103
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 92
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ifaceName:Ljava/lang/String;

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 103
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 94
    :cond_60
    :try_start_60
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6e
    .catchall {:try_start_60 .. :try_end_6e} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_79

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_75

    goto :goto_18

    .line 103
    :cond_75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_79
    :try_start_79
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->appInfo:[B

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_83
    .catchall {:try_start_79 .. :try_end_83} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8a

    goto :goto_18

    .line 103
    :cond_8a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_8e
    :try_start_8e
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->serviceNameOutOfBand:[B

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_98
    .catchall {:try_start_8e .. :try_end_98} :catchall_b3

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a0

    goto/16 :goto_18

    .line 103
    :cond_a0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 100
    :cond_a4
    :try_start_a4
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->discoverySessionId:B
    :try_end_aa
    .catchall {:try_start_a4 .. :try_end_aa} :catchall_b3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_af

    goto/16 :goto_18

    .line 103
    :cond_af
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_b3
    move-exception p0

    goto :goto_bd

    .line 86
    :cond_b5
    :try_start_b5
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_bd
    .catchall {:try_start_b5 .. :try_end_bd} :catchall_b3

    :goto_bd
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_c4

    .line 103
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_c4
    add-int/2addr v0, v1

    .line 105
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 106
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 68
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 69
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->acceptRequest:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 70
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ndpInstanceId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ifaceName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 73
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->appInfo:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 74
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->serviceNameOutOfBand:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 75
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->discoverySessionId:B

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
