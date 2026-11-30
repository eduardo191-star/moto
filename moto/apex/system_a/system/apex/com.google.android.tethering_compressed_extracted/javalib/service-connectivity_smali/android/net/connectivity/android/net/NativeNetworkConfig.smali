.class public Landroid/net/connectivity/android/net/NativeNetworkConfig;
.super Ljava/lang/Object;
.source "NativeNetworkConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/NativeNetworkConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final excludeLocalRoutes:Z

.field public final netId:I

.field public final networkType:I

.field public final permission:I

.field public final secure:Z

.field public final vpnType:I


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/NativeNetworkConfig;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/android/net/NativeNetworkConfig;->internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 55
    new-instance v0, Landroid/net/connectivity/android/net/NativeNetworkConfig$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IIIZIZ)V
    .registers 7

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->netId:I

    .line 83
    iput p2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->networkType:I

    .line 84
    iput p3, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->permission:I

    .line 85
    iput-boolean p4, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->secure:Z

    .line 86
    iput p5, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->vpnType:I

    .line 87
    iput-boolean p6, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->excludeLocalRoutes:Z

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/NativeNetworkConfig;
    .registers 7

    .line 91
    new-instance v0, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;-><init>()V

    .line 92
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 93
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_f3

    .line 95
    :try_start_13
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    .line 96
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 98
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 99
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->setNetId(I)Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;

    .line 100
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 102
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 103
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->setNetworkType(I)Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;

    .line 104
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_75

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_70

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_70
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 106
    :cond_75
    :try_start_75
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 107
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->setPermission(I)Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;

    .line 108
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_97

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;
    :try_end_86
    .catchall {:try_start_75 .. :try_end_86} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_92

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_92
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 110
    :cond_97
    :try_start_97
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 111
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->setSecure(Z)Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;

    .line 112
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_b9

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;
    :try_end_a8
    .catchall {:try_start_97 .. :try_end_a8} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_b4

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_b4
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 114
    :cond_b9
    :try_start_b9
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 115
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->setVpnType(I)Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;

    .line 116
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_db

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;
    :try_end_ca
    .catchall {:try_start_b9 .. :try_end_ca} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_d6

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_d6
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 118
    :cond_db
    :try_start_db
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 119
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->setExcludeLocalRoutes(Z)Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;
    :try_end_e2
    .catchall {:try_start_db .. :try_end_e2} :catchall_fb

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_ee

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_ee
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 95
    :cond_f3
    :try_start_f3
    new-instance v3, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v3, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_fb
    .catchall {:try_start_f3 .. :try_end_fb} :catchall_fb

    :catchall_fb
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_107

    add-int/2addr v1, v2

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 125
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NativeNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0

    .line 122
    :cond_107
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

    .line 143
    :cond_8
    instance-of v2, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;

    if-nez v2, :cond_d

    return v1

    .line 144
    :cond_d
    check-cast p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;

    .line 145
    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->netId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;->netId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22

    return v1

    .line 146
    :cond_22
    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->networkType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;->networkType:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    return v1

    .line 147
    :cond_35
    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->permission:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;->permission:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    return v1

    .line 148
    :cond_48
    iget-boolean v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->secure:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;->secure:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5b

    return v1

    .line 149
    :cond_5b
    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->vpnType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;->vpnType:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    return v1

    .line 150
    :cond_6e
    iget-boolean p0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->excludeLocalRoutes:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    iget-boolean p1, p1, Landroid/net/connectivity/android/net/NativeNetworkConfig;->excludeLocalRoutes:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_81

    return v1

    :cond_81
    return v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x6

    .line 156
    new-array v0, v0, [Ljava/io/Serializable;

    iget v1, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->netId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->networkType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->permission:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-boolean v1, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->secure:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->vpnType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-boolean p0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->excludeLocalRoutes:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const/4 v1, 0x5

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

    .line 130
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->netId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "networkType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->networkType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "permission: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->permission:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 134
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "secure: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->secure:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "vpnType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->vpnType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "excludeLocalRoutes: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->excludeLocalRoutes:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 137
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "NativeNetworkConfig"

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

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 69
    iget v0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->netId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    iget v0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->networkType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget v0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->permission:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget-boolean v0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->secure:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 73
    iget v0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->vpnType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    iget-boolean p0, p0, Landroid/net/connectivity/android/net/NativeNetworkConfig;->excludeLocalRoutes:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 76
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 77
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
