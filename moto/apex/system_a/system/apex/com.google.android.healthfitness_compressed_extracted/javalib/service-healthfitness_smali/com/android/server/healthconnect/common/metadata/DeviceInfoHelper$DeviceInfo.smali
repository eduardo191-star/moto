.class public final Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mDeviceId:Ljava/lang/String;

.field public final mDeviceType:I

.field public final mDisplayName:Ljava/lang/String;

.field public final mManufacturer:Ljava/lang/String;

.field public final mModel:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 7
    .line 8
    iput p3, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 9
    .line 10
    iput-object p4, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p5, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    const/4 v1, 0x1

    .line 6
    if-ne p0, p1, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    const-class v2, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    if-eq v2, v3, :cond_11

    .line 16
    .line 17
    return v0

    .line 18
    :cond_11
    check-cast p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 19
    .line 20
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 21
    .line 22
    iget-object v3, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 23
    .line 24
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-nez v2, :cond_1e

    .line 29
    .line 30
    return v0

    .line 31
    :cond_1e
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 32
    .line 33
    iget-object v3, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 34
    .line 35
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-nez v2, :cond_29

    .line 40
    .line 41
    return v0

    .line 42
    :cond_29
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 43
    .line 44
    iget-object v3, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 45
    .line 46
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-nez v2, :cond_34

    .line 51
    .line 52
    return v0

    .line 53
    :cond_34
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 54
    .line 55
    iget-object v3, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 56
    .line 57
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    if-nez v2, :cond_3f

    .line 62
    .line 63
    return v0

    .line 64
    :cond_3f
    iget p0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 65
    .line 66
    iget p1, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 67
    .line 68
    if-ne p0, p1, :cond_46

    .line 69
    .line 70
    return v1

    .line 71
    :cond_46
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 3
    .line 4
    if-eqz v1, :cond_a

    .line 5
    .line 6
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    goto :goto_b

    .line 11
    :cond_a
    move v1, v0

    .line 12
    :goto_b
    mul-int/lit8 v1, v1, 0x1f

    .line 13
    .line 14
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 15
    .line 16
    if-eqz v2, :cond_16

    .line 17
    .line 18
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    goto :goto_17

    .line 23
    :cond_16
    move v2, v0

    .line 24
    :goto_17
    add-int/2addr v1, v2

    .line 25
    iget v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 26
    .line 27
    add-int/2addr v1, v2

    .line 28
    mul-int/lit8 v1, v1, 0x1f

    .line 29
    .line 30
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 31
    .line 32
    if-eqz v2, :cond_26

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    goto :goto_27

    .line 39
    :cond_26
    move v2, v0

    .line 40
    :goto_27
    add-int/2addr v1, v2

    .line 41
    mul-int/lit8 v1, v1, 0x1f

    .line 42
    .line 43
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 44
    .line 45
    if-eqz p0, :cond_32

    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    :cond_32
    add-int/2addr v1, v0

    .line 52
    return v1
.end method
