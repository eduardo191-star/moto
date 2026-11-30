.class public Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;
.super Ljava/lang/Object;
.source "NanDataPathScheduleUpdateInd.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

.field public ndpInstanceIds:[I

.field public peerDiscoveryAddress:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 78
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 80
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 81
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 85
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 86
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    return p0

    :cond_24
    return v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->describeContents(Ljava/lang/Object;)I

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
    .registers 7

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_68

    .line 57
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_66

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 67
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 65
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 58
    :cond_21
    :try_start_21
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_66

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_3b

    goto :goto_18

    .line 65
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 60
    :cond_3f
    :try_start_3f
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4d
    .catchall {:try_start_3f .. :try_end_4d} :catchall_66

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_58

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_54

    goto :goto_18

    .line 65
    :cond_54
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 62
    :cond_58
    :try_start_58
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->ndpInstanceIds:[I
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_66

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_62

    goto :goto_18

    .line 65
    :cond_62
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_66
    move-exception p0

    goto :goto_70

    .line 56
    :cond_68
    :try_start_68
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    :goto_70
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_77

    .line 65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_77
    add-int/2addr v0, v1

    .line 67
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 68
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 42
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 44
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 45
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->ndpInstanceIds:[I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeIntArray([I)V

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
