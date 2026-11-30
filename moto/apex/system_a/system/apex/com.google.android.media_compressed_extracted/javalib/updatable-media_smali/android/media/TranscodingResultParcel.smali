.class public Landroid/media/TranscodingResultParcel;
.super Ljava/lang/Object;
.source "TranscodingResultParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/media/TranscodingResultParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist actualBitrateBps:I

.field public blacklist sessionId:I

.field public blacklist sessionStats:Landroid/media/TranscodingSessionStats;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Landroid/media/TranscodingResultParcel$1;

    invoke-direct {v0}, Landroid/media/TranscodingResultParcel$1;-><init>()V

    sput-object v0, Landroid/media/TranscodingResultParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Landroid/media/TranscodingResultParcel;->sessionId:I

    .line 24
    iput v0, p0, Landroid/media/TranscodingResultParcel;->actualBitrateBps:I

    return-void
.end method

.method private blacklist describeContents(Ljava/lang/Object;)I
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
.method public whitelist describeContents()I
    .registers 2

    .line 76
    iget-object v0, p0, Landroid/media/TranscodingResultParcel;->sessionStats:Landroid/media/TranscodingSessionStats;

    invoke-direct {p0, v0}, Landroid/media/TranscodingResultParcel;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_5f

    .line 60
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

    .line 70
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 68
    :cond_1d
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 61
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingResultParcel;->sessionId:I

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 68
    :cond_32
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 63
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingResultParcel;->actualBitrateBps:I

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 68
    :cond_47
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 65
    :cond_4b
    :try_start_4b
    sget-object v2, Landroid/media/TranscodingSessionStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/TranscodingSessionStats;

    iput-object v2, p0, Landroid/media/TranscodingResultParcel;->sessionStats:Landroid/media/TranscodingSessionStats;
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_5d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_59

    goto :goto_18

    .line 68
    :cond_59
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_5d
    move-exception p0

    goto :goto_67

    .line 59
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

    .line 68
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_6e
    add-int/2addr v0, v1

    .line 70
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 71
    throw p0
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 45
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget v1, p0, Landroid/media/TranscodingResultParcel;->sessionId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    iget v1, p0, Landroid/media/TranscodingResultParcel;->actualBitrateBps:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget-object p0, p0, Landroid/media/TranscodingResultParcel;->sessionStats:Landroid/media/TranscodingSessionStats;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 50
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 51
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
