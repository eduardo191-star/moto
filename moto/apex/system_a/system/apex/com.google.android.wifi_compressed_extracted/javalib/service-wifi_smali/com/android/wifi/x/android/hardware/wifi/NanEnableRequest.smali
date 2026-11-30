.class public Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;
.super Ljava/lang/Object;
.source "NanEnableRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

.field public debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

.field public hopCountMax:B

.field public operateInBand:[Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->hopCountMax:B

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 81
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 82
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 75
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 76
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->describeContents(Ljava/lang/Object;)I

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
    .registers 7

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_81

    .line 57
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_7f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 69
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 67
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 58
    :cond_21
    :try_start_21
    const-class v2, [Z

    const/4 v4, 0x3

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Z

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->operateInBand:[Z

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_7f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_3b

    goto :goto_18

    .line 67
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 60
    :cond_3f
    :try_start_3f
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->hopCountMax:B

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_7f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_54

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_50

    goto :goto_18

    .line 67
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 62
    :cond_54
    :try_start_54
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_62
    .catchall {:try_start_54 .. :try_end_62} :catchall_7f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_6d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_69

    goto :goto_18

    .line 67
    :cond_69
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 64
    :cond_6d
    :try_start_6d
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;
    :try_end_77
    .catchall {:try_start_6d .. :try_end_77} :catchall_7f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7b

    goto :goto_18

    .line 67
    :cond_7b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_7f
    move-exception p0

    goto :goto_89

    .line 56
    :cond_81
    :try_start_81
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_89
    .catchall {:try_start_81 .. :try_end_89} :catchall_7f

    :goto_89
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_90

    .line 67
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_90
    add-int/2addr v0, v1

    .line 69
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 70
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 41
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->operateInBand:[Z

    const/4 v2, 0x3

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 43
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->hopCountMax:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 44
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 45
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 47
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 48
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
