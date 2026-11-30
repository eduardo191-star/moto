.class public Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
.super Ljava/lang/Object;
.source "DohParamsParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final dohpath:Ljava/lang/String;

.field public final ips:[Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final port:I


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 43
    new-instance v0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->name:Ljava/lang/String;

    .line 69
    iput-object p2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->ips:[Ljava/lang/String;

    .line 70
    iput-object p3, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->dohpath:Ljava/lang/String;

    .line 71
    iput p4, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->port:I

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    .registers 7

    .line 75
    new-instance v0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;-><init>()V

    .line 76
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 77
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_af

    .line 79
    :try_start_13
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    .line 80
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_b7

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 100
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 98
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 83
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setName(Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    .line 84
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_b7

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 100
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 98
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 86
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 87
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setIps([Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    .line 88
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_75

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_b7

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_70

    add-int/2addr v1, v2

    .line 100
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 98
    :cond_70
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 90
    :cond_75
    :try_start_75
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 91
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setDohpath(Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    .line 92
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_97

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    :try_end_86
    .catchall {:try_start_75 .. :try_end_86} :catchall_b7

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_92

    add-int/2addr v1, v2

    .line 100
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 98
    :cond_92
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_97
    :try_start_97
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 95
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setPort(I)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;
    :try_end_9e
    .catchall {:try_start_97 .. :try_end_9e} :catchall_b7

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_aa

    add-int/2addr v1, v2

    .line 100
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 98
    :cond_aa
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 79
    :cond_af
    :try_start_af
    new-instance v3, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v3, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_b7
    .catchall {:try_start_af .. :try_end_b7} :catchall_b7

    :catchall_b7
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_c3

    add-int/2addr v1, v2

    .line 100
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 98
    :cond_c3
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

    .line 117
    :cond_8
    instance-of v2, p1, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    if-nez v2, :cond_d

    return v1

    .line 118
    :cond_d
    check-cast p1, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    .line 119
    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->name:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    return v1

    .line 120
    :cond_1a
    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->ips:[Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->ips:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    return v1

    .line 121
    :cond_25
    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->dohpath:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->dohpath:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    return v1

    .line 122
    :cond_30
    iget p0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->port:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget p1, p1, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->port:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    return v1

    :cond_43
    return v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x4

    .line 128
    new-array v0, v0, [Ljava/io/Serializable;

    const/4 v1, 0x0

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->name:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->ips:[Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->dohpath:Ljava/lang/String;

    aput-object v2, v0, v1

    iget p0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->port:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x3

    aput-object p0, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->deepHashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 106
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "name: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->name:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ips: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->ips:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dohpath: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->dohpath:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "port: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->port:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 111
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "DohParamsParcel"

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

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    iget-object v0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->ips:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->dohpath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 60
    iget p0, p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->port:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 62
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 63
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
