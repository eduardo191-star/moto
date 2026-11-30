.class public Landroid/net/connectivity/android/net/ResolverParamsParcel;
.super Ljava/lang/Object;
.source "ResolverParamsParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/ResolverParamsParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public baseTimeoutMsec:I

.field public caCertificate:Ljava/lang/String;

.field public dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

.field public domains:[Ljava/lang/String;

.field public interfaceNames:[Ljava/lang/String;

.field public maxSamples:I

.field public meteredNetwork:Z

.field public minSamples:I

.field public netId:I

.field public resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

.field public retryCount:I

.field public sampleValiditySeconds:I

.field public servers:[Ljava/lang/String;

.field public successThreshold:I

.field public tlsConnectTimeoutMs:I

.field public tlsFingerprints:[Ljava/lang/String;

.field public tlsName:Ljava/lang/String;

.field public tlsServers:[Ljava/lang/String;

.field public transportTypes:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Landroid/net/connectivity/android/net/ResolverParamsParcel$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/ResolverParamsParcel$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    .line 14
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    .line 15
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    .line 16
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    .line 17
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    .line 18
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    .line 19
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    .line 24
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    .line 25
    const-string v1, ""

    iput-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    .line 26
    iput v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    .line 28
    new-array v1, v0, [I

    iput-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    .line 29
    iput-boolean v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    .line 31
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 188
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 189
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 182
    iget-object v0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    invoke-direct {p0, v0}, Landroid/net/connectivity/android/net/ResolverParamsParcel;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 183
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    invoke-direct {p0, v1}, Landroid/net/connectivity/android/net/ResolverParamsParcel;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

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

    .line 151
    :cond_8
    instance-of v2, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;

    if-nez v2, :cond_d

    return v1

    .line 152
    :cond_d
    check-cast p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;

    .line 153
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22

    return v1

    .line 154
    :cond_22
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    return v1

    .line 155
    :cond_35
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    return v1

    .line 156
    :cond_48
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5b

    return v1

    .line 157
    :cond_5b
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    return v1

    .line 158
    :cond_6e
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    return v1

    .line 159
    :cond_81
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_94

    return v1

    .line 160
    :cond_94
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9f

    return v1

    .line 161
    :cond_9f
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_aa

    return v1

    .line 162
    :cond_aa
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b5

    return v1

    .line 163
    :cond_b5
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c0

    return v1

    .line 164
    :cond_c0
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_cb

    return v1

    .line 165
    :cond_cb
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d6

    return v1

    .line 166
    :cond_d6
    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e9

    return v1

    .line 167
    :cond_e9
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f4

    return v1

    .line 168
    :cond_f4
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ff

    return v1

    .line 169
    :cond_ff
    iget-boolean v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_112

    return v1

    .line 170
    :cond_112
    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    iget-object v3, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    invoke-static {v2, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11d

    return v1

    .line 171
    :cond_11d
    iget-object p0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    iget-object p1, p1, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_128

    return v1

    :cond_128
    return v0
.end method

.method public hashCode()I
    .registers 22

    move-object/from16 v0, p0

    .line 177
    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    iget-object v10, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    iget-object v11, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    iget-object v12, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    iget-object v13, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    iget-object v14, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    iget v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget-object v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    move-object/from16 v16, v1

    iget-object v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    move-object/from16 v17, v1

    iget-boolean v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v18

    iget-object v1, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    iget-object v0, v0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    move-object/from16 v20, v0

    move-object/from16 v19, v1

    filled-new-array/range {v2 .. v20}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->deepHashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_1c1

    .line 78
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 120
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 118
    :cond_1d
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 79
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 118
    :cond_32
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 81
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 118
    :cond_47
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 118
    :cond_5c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 118
    :cond_71
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 118
    :cond_86
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 118
    :cond_9c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 91
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 118
    :cond_b2
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 93
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 118
    :cond_c8
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 95
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 118
    :cond_de
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 97
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 118
    :cond_f4
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 99
    :cond_f8
    :try_start_f8
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_10e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10a

    goto/16 :goto_18

    .line 118
    :cond_10a
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 101
    :cond_10e
    :try_start_10e
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_124

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_120

    goto/16 :goto_18

    .line 118
    :cond_120
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 103
    :cond_124
    :try_start_124
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    .line 104
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12e
    .catchall {:try_start_124 .. :try_end_12e} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_136

    goto/16 :goto_18

    .line 118
    :cond_136
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 105
    :cond_13a
    :try_start_13a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_144
    .catchall {:try_start_13a .. :try_end_144} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_150

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_14c

    goto/16 :goto_18

    .line 118
    :cond_14c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 107
    :cond_150
    :try_start_150
    sget-object v2, Landroid/net/connectivity/android/net/ResolverOptionsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_15e
    .catchall {:try_start_150 .. :try_end_15e} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_16a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_166

    goto/16 :goto_18

    .line 118
    :cond_166
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 109
    :cond_16a
    :try_start_16a
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_174
    .catchall {:try_start_16a .. :try_end_174} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_180

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_17c

    goto/16 :goto_18

    .line 118
    :cond_17c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 111
    :cond_180
    :try_start_180
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_18a
    .catchall {:try_start_180 .. :try_end_18a} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_196

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_192

    goto/16 :goto_18

    .line 118
    :cond_192
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 113
    :cond_196
    :try_start_196
    sget-object v2, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1a4
    .catchall {:try_start_196 .. :try_end_1a4} :catchall_1bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1b0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1ac

    goto/16 :goto_18

    .line 118
    :cond_1ac
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 115
    :cond_1b0
    :try_start_1b0
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;
    :try_end_1b6
    .catchall {:try_start_1b0 .. :try_end_1b6} :catchall_1bf

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1bb

    goto/16 :goto_18

    .line 118
    :cond_1bb
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_1bf
    move-exception p0

    goto :goto_1c9

    .line 77
    :cond_1c1
    :try_start_1c1
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1c9
    .catchall {:try_start_1c1 .. :try_end_1c9} :catchall_1bf

    :goto_1c9
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_1d0

    .line 118
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_1d0
    add-int/2addr v0, v1

    .line 120
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 121
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 125
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sampleValiditySeconds: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "successThreshold: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "minSamples: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "maxSamples: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "baseTimeoutMsec: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "retryCount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "servers: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 134
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "domains: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tlsName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tlsServers: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tlsFingerprints: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "caCertificate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tlsConnectTimeoutMs: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resolverOptions: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "transportTypes: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "meteredNetwork: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dohParams: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "interfaceNames: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 145
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "ResolverParamsParcel"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 47
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->baseTimeoutMsec:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->retryCount:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 56
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 57
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 58
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 59
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsFingerprints:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 60
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->caCertificate:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    iget v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsConnectTimeoutMs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->resolverOptions:Landroid/net/connectivity/android/net/ResolverOptionsParcel;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 63
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 64
    iget-boolean v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 65
    iget-object v1, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 66
    iget-object p0, p0, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 69
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
