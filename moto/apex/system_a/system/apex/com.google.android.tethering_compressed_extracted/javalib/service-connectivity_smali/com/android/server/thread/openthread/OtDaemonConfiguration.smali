.class public Lcom/android/server/thread/openthread/OtDaemonConfiguration;
.super Ljava/lang/Object;
.source "OtDaemonConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/thread/openthread/OtDaemonConfiguration;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final borderRouterAutoJoinEnabled:Z

.field public final borderRouterEnabled:Z

.field public final countryCodeEnabled:Z

.field public final dhcpv6PdEnabled:Z

.field public final modelName:Ljava/lang/String;

.field public final nat64Enabled:Z

.field public final srpServerWaitForBorderRoutingEnabled:Z

.field public final vendorName:Ljava/lang/String;

.field public final vendorSwVersion:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->internalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 86
    new-instance v0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$1;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$1;-><init>()V

    sput-object v0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ZZZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterEnabled:Z

    .line 117
    iput-boolean p2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->nat64Enabled:Z

    .line 118
    iput-boolean p3, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->dhcpv6PdEnabled:Z

    .line 119
    iput-boolean p4, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->srpServerWaitForBorderRoutingEnabled:Z

    .line 120
    iput-boolean p5, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterAutoJoinEnabled:Z

    .line 121
    iput-boolean p6, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->countryCodeEnabled:Z

    .line 122
    iput-object p7, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorName:Ljava/lang/String;

    .line 123
    iput-object p8, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorSwVersion:Ljava/lang/String;

    .line 124
    iput-object p9, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->modelName:Ljava/lang/String;

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    .registers 7

    .line 128
    new-instance v0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;-><init>()V

    .line 129
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 130
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_159

    .line 132
    :try_start_13
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    .line 133
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 135
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 136
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setBorderRouterEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 137
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 139
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 140
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setNat64Enabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 141
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_75

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_70

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_70
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 143
    :cond_75
    :try_start_75
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 144
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setDhcpv6PdEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 145
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_97

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_86
    .catchall {:try_start_75 .. :try_end_86} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_92

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_92
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 147
    :cond_97
    :try_start_97
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 148
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setSrpServerWaitForBorderRoutingEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 149
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_b9

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_a8
    .catchall {:try_start_97 .. :try_end_a8} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_b4

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_b4
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 151
    :cond_b9
    :try_start_b9
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 152
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setBorderRouterAutoJoinEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 153
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_db

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_ca
    .catchall {:try_start_b9 .. :try_end_ca} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_d6

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_d6
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 155
    :cond_db
    :try_start_db
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 156
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setCountryCodeEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 157
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_fd

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_ec
    .catchall {:try_start_db .. :try_end_ec} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_f8

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_f8
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 159
    :cond_fd
    :try_start_fd
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setVendorName(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 161
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_11f

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_10e
    .catchall {:try_start_fd .. :try_end_10e} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_11a

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_11a
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 163
    :cond_11f
    :try_start_11f
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 164
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setVendorSwVersion(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    .line 165
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_141

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    :try_end_130
    .catchall {:try_start_11f .. :try_end_130} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_13c

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_13c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 167
    :cond_141
    :try_start_141
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 168
    invoke-virtual {v0, v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setModelName(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    :try_end_148
    .catchall {:try_start_141 .. :try_end_148} :catchall_161

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_154

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_154
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 132
    :cond_159
    :try_start_159
    new-instance v3, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v3, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_161
    .catchall {:try_start_159 .. :try_end_161} :catchall_161

    :catchall_161
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_16d

    add-int/2addr v1, v2

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0

    .line 171
    :cond_16d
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

    .line 195
    :cond_8
    instance-of v2, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    if-nez v2, :cond_d

    return v1

    .line 196
    :cond_d
    check-cast p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    .line 197
    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22

    return v1

    .line 198
    :cond_22
    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->nat64Enabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->nat64Enabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    return v1

    .line 199
    :cond_35
    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->dhcpv6PdEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->dhcpv6PdEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    return v1

    .line 200
    :cond_48
    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->srpServerWaitForBorderRoutingEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->srpServerWaitForBorderRoutingEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5b

    return v1

    .line 201
    :cond_5b
    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterAutoJoinEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterAutoJoinEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    return v1

    .line 202
    :cond_6e
    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->countryCodeEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->countryCodeEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    return v1

    .line 203
    :cond_81
    iget-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorName:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8c

    return v1

    .line 204
    :cond_8c
    iget-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorSwVersion:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorSwVersion:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_97

    return v1

    .line 205
    :cond_97
    iget-object p0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->modelName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->modelName:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a2

    return v1

    :cond_a2
    return v0
.end method

.method public hashCode()I
    .registers 4

    const/16 v0, 0x9

    .line 211
    new-array v0, v0, [Ljava/io/Serializable;

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->nat64Enabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->dhcpv6PdEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->srpServerWaitForBorderRoutingEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterAutoJoinEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->countryCodeEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorName:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorSwVersion:Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    iget-object p0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->modelName:Ljava/lang/String;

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

    .line 179
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "borderRouterEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "nat64Enabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->nat64Enabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 182
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dhcpv6PdEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->dhcpv6PdEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "srpServerWaitForBorderRoutingEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->srpServerWaitForBorderRoutingEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "borderRouterAutoJoinEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterAutoJoinEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "countryCodeEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->countryCodeEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 186
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "vendorName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorName:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "vendorSwVersion: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorSwVersion:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 188
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "modelName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->modelName:Ljava/lang/String;

    invoke-static {p0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 189
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "OtDaemonConfiguration"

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

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 101
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->nat64Enabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 102
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->dhcpv6PdEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 103
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->srpServerWaitForBorderRoutingEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 104
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->borderRouterAutoJoinEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 105
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->countryCodeEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 106
    iget-object v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->vendorSwVersion:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 108
    iget-object p0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->modelName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 110
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 111
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 112
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
