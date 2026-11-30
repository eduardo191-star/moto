.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;
.super Ljava/lang/Object;
.source "QosPolicyScsData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public QosCharacteristics:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

.field public classifierParams:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

.field public direction:B

.field public policyId:B

.field public userPriority:B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->policyId:B

    .line 22
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->userPriority:B

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 89
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 90
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 83
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->classifierParams:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 84
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->QosCharacteristics:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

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

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_8d

    .line 63
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_8b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 77
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 75
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 64
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->policyId:B

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_8b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 75
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 66
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->userPriority:B

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_8b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 75
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 68
    :cond_4b
    :try_start_4b
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->classifierParams:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_8b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_64

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_60

    goto :goto_18

    .line 75
    :cond_60
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 70
    :cond_64
    :try_start_64
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->direction:B

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_8b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_79

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_75

    goto :goto_18

    .line 75
    :cond_75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 72
    :cond_79
    :try_start_79
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->QosCharacteristics:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;
    :try_end_83
    .catchall {:try_start_79 .. :try_end_83} :catchall_8b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_87

    goto :goto_18

    .line 75
    :cond_87
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_8b
    move-exception p0

    goto :goto_95

    .line 62
    :cond_8d
    :try_start_8d
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_95
    .catchall {:try_start_8d .. :try_end_95} :catchall_8b

    :goto_95
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_9c

    .line 75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_9c
    add-int/2addr v0, v1

    .line 77
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 78
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 46
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->policyId:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 48
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->userPriority:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 49
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->classifierParams:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 50
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->direction:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 51
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->QosCharacteristics:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 53
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 54
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
