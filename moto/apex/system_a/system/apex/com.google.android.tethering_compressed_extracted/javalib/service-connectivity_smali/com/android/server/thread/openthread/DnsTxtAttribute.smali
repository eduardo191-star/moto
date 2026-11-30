.class public Lcom/android/server/thread/openthread/DnsTxtAttribute;
.super Ljava/lang/Object;
.source "DnsTxtAttribute.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/thread/openthread/DnsTxtAttribute;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final name:Ljava/lang/String;

.field public final value:[B


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/DnsTxtAttribute;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/thread/openthread/DnsTxtAttribute;->internalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Lcom/android/server/thread/openthread/DnsTxtAttribute$1;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$1;-><init>()V

    sput-object v0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    .line 56
    iput-object p2, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/DnsTxtAttribute;
    .registers 7

    .line 60
    new-instance v0, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;-><init>()V

    .line 61
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 62
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_6b

    .line 64
    :try_start_13
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;

    .line 65
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_73

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 77
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 78
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0

    .line 75
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 67
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 68
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->setName(Ljava/lang/String;)Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;

    .line 69
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_73

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 77
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 78
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0

    .line 75
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 72
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->setValue([B)Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;
    :try_end_5a
    .catchall {:try_start_53 .. :try_end_5a} :catchall_73

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_66

    add-int/2addr v1, v2

    .line 77
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 78
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0

    .line 75
    :cond_66
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 64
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

    .line 77
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 78
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->build()Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0

    .line 75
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

    .line 92
    :cond_8
    instance-of v2, p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;

    if-nez v2, :cond_d

    return v1

    .line 93
    :cond_d
    check-cast p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;

    .line 94
    iget-object v2, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    return v1

    .line 95
    :cond_1a
    iget-object p0, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

    iget-object p1, p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    return v1

    :cond_25
    return v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x2

    .line 101
    new-array v0, v0, [Ljava/io/Serializable;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object p0, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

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

    .line 83
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "name: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 86
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "DnsTxtAttribute"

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

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget-object v0, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 47
    iget-object p0, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 49
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 50
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
