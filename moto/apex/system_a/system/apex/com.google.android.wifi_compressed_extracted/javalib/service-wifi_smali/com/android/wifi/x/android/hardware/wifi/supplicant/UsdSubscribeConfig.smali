.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;
.super Ljava/lang/Object;
.source "UsdSubscribeConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public queryPeriodMillis:I

.field public subscribeType:B

.field public usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->queryPeriodMillis:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 72
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 73
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 67
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->describeContents(Ljava/lang/Object;)I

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

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_5f

    .line 51
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 61
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 59
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 52
    :cond_21
    :try_start_21
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_36

    goto :goto_18

    .line 59
    :cond_36
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 54
    :cond_3a
    :try_start_3a
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->subscribeType:B

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_44
    .catchall {:try_start_3a .. :try_end_44} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4b

    goto :goto_18

    .line 59
    :cond_4b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 56
    :cond_4f
    :try_start_4f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->queryPeriodMillis:I
    :try_end_55
    .catchall {:try_start_4f .. :try_end_55} :catchall_5d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_59

    goto :goto_18

    .line 59
    :cond_59
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_5d
    move-exception p0

    goto :goto_67

    .line 50
    :cond_5f
    :try_start_5f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_67
    .catchall {:try_start_5f .. :try_end_67} :catchall_5d

    :goto_67
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_6e

    .line 59
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_6e
    add-int/2addr v0, v1

    .line 61
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 62
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 37
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 38
    iget-byte p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->subscribeType:B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 39
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->queryPeriodMillis:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 41
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 42
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
