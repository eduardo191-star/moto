.class public Lcom/android/server/thread/openthread/InfraLinkState;
.super Ljava/lang/Object;
.source "InfraLinkState.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/thread/openthread/InfraLinkState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final dnsServers:Ljava/util/List;

.field public final interfaceName:Ljava/lang/String;

.field public final nat64Prefix:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/InfraLinkState;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/thread/openthread/InfraLinkState;->internalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Lcom/android/server/thread/openthread/InfraLinkState$1;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/InfraLinkState$1;-><init>()V

    sput-object v0, Lcom/android/server/thread/openthread/InfraLinkState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    if-nez p3, :cond_b

    const/4 p1, 0x0

    goto :goto_f

    .line 65
    :cond_b
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :goto_f
    iput-object p1, p0, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/InfraLinkState;
    .registers 7

    .line 69
    new-instance v0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;-><init>()V

    .line 70
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 71
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_8d

    .line 73
    :try_start_13
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    .line 74
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_95

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 90
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    return-object p0

    .line 88
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 76
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 77
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setInterfaceName(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    .line 78
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_95

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 90
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    return-object p0

    .line 88
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 80
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 81
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setNat64Prefix(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    .line 82
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_75

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_95

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_70

    add-int/2addr v1, v2

    .line 90
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    return-object p0

    .line 88
    :cond_70
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_75
    :try_start_75
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v3

    .line 85
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setDnsServers(Ljava/util/List;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    :try_end_7c
    .catchall {:try_start_75 .. :try_end_7c} :catchall_95

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_88

    add-int/2addr v1, v2

    .line 90
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    return-object p0

    .line 88
    :cond_88
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 73
    :cond_8d
    :try_start_8d
    new-instance v3, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v3, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_95
    .catchall {:try_start_8d .. :try_end_95} :catchall_95

    :catchall_95
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_a1

    add-int/2addr v1, v2

    .line 90
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    return-object p0

    .line 88
    :cond_a1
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

    .line 106
    :cond_8
    instance-of v2, p1, Lcom/android/server/thread/openthread/InfraLinkState;

    if-nez v2, :cond_d

    return v1

    .line 107
    :cond_d
    check-cast p1, Lcom/android/server/thread/openthread/InfraLinkState;

    .line 108
    iget-object v2, p0, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    return v1

    .line 109
    :cond_1a
    iget-object v2, p0, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    return v1

    .line 110
    :cond_25
    iget-object p0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30

    return v1

    :cond_30
    return v0
.end method

.method public hashCode()I
    .registers 3

    .line 116
    iget-object v0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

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

    .line 96
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "interfaceName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "nat64Prefix: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dnsServers: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 100
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "InfraLinkState"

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

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget-object v0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 55
    iget-object p0, p0, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 57
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 58
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
