.class public Landroid/net/connectivity/android/net/UidRangeParcel;
.super Ljava/lang/Object;
.source "UidRangeParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/UidRangeParcel$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/UidRangeParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final start:I

.field public final stop:I


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/UidRangeParcel;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/android/net/UidRangeParcel;->internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/UidRangeParcel;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Landroid/net/connectivity/android/net/UidRangeParcel$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/UidRangeParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->start:I

    .line 55
    iput p2, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->stop:I

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/UidRangeParcel;
    .registers 7

    .line 59
    new-instance v0, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;-><init>()V

    .line 60
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 61
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_6b

    .line 63
    :try_start_13
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;

    .line 64
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_73

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 76
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;

    move-result-object p0

    return-object p0

    .line 74
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 66
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 67
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->setStart(I)Landroid/net/connectivity/android/net/UidRangeParcel$Builder;

    .line 68
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_73

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 76
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;

    move-result-object p0

    return-object p0

    .line 74
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 70
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 71
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->setStop(I)Landroid/net/connectivity/android/net/UidRangeParcel$Builder;
    :try_end_5a
    .catchall {:try_start_53 .. :try_end_5a} :catchall_73

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_66

    add-int/2addr v1, v2

    .line 76
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;

    move-result-object p0

    return-object p0

    .line 74
    :cond_66
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 63
    :cond_6b
    :try_start_6b
    new-instance v3, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v3, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_73
    .catchall {:try_start_6b .. :try_end_73} :catchall_73

    :catchall_73
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_7f

    add-int/2addr v1, v2

    .line 76
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/UidRangeParcel$Builder;->build()Landroid/net/connectivity/android/net/UidRangeParcel;

    move-result-object p0

    return-object p0

    .line 74
    :cond_7f
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 91
    :cond_8
    instance-of v2, p1, Landroid/net/connectivity/android/net/UidRangeParcel;

    if-nez v2, :cond_d

    return v1

    .line 92
    :cond_d
    check-cast p1, Landroid/net/connectivity/android/net/UidRangeParcel;

    .line 93
    iget v2, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->start:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/UidRangeParcel;->start:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22

    return v1

    .line 94
    :cond_22
    iget p0, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->stop:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget p1, p1, Landroid/net/connectivity/android/net/UidRangeParcel;->stop:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    return v1

    :cond_35
    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 100
    iget v0, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->start:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->stop:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->deepHashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 82
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "start: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->start:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stop: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->stop:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 85
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "UidRangeParcel"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget v0, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->start:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget p0, p0, Landroid/net/connectivity/android/net/UidRangeParcel;->stop:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 48
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 49
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
