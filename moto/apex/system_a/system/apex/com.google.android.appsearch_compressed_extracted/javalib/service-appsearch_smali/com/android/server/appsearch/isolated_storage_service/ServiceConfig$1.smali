.class public final Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig$1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 9

    .line 1
    new-instance p0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;

    .line 2
    .line 3
    invoke-direct {p0}, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x4

    .line 15
    const-string v3, "Overflow in the size of parcelable"

    .line 16
    .line 17
    const v4, 0x7fffffff

    .line 18
    .line 19
    .line 20
    if-lt v1, v2, :cond_6a

    .line 21
    .line 22
    :try_start_15
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 23
    .line 24
    .line 25
    move-result v2
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_68

    .line 26
    sub-int/2addr v2, v0

    .line 27
    if-lt v2, v1, :cond_2a

    .line 28
    .line 29
    sub-int/2addr v4, v1

    .line 30
    if-gt v0, v4, :cond_24

    .line 31
    .line 32
    :goto_1f
    add-int/2addr v0, v1

    .line 33
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_24
    new-instance p0, Landroid/os/BadParcelableException;

    .line 38
    .line 39
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw p0

    .line 43
    :cond_2a
    :try_start_2a
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    .line 44
    .line 45
    .line 46
    move-result-wide v5

    .line 47
    iput-wide v5, p0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;->pVmMemoryBytes:J

    .line 48
    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 50
    .line 51
    .line 52
    move-result v2
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_68

    .line 53
    sub-int/2addr v2, v0

    .line 54
    if-lt v2, v1, :cond_41

    .line 55
    .line 56
    sub-int/2addr v4, v1

    .line 57
    if-gt v0, v4, :cond_3b

    .line 58
    .line 59
    goto :goto_1f

    .line 60
    :cond_3b
    new-instance p0, Landroid/os/BadParcelableException;

    .line 61
    .line 62
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p0

    .line 66
    :cond_41
    :try_start_41
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    iput v2, p0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;->pCachedSamplingInterval:I

    .line 71
    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 73
    .line 74
    .line 75
    move-result v2
    :try_end_4b
    .catchall {:try_start_41 .. :try_end_4b} :catchall_68

    .line 76
    sub-int/2addr v2, v0

    .line 77
    if-lt v2, v1, :cond_58

    .line 78
    .line 79
    sub-int/2addr v4, v1

    .line 80
    if-gt v0, v4, :cond_52

    .line 81
    .line 82
    goto :goto_1f

    .line 83
    :cond_52
    new-instance p0, Landroid/os/BadParcelableException;

    .line 84
    .line 85
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw p0

    .line 89
    :cond_58
    :try_start_58
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    .line 90
    .line 91
    .line 92
    move-result-wide v5

    .line 93
    iput-wide v5, p0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;->pCachedMinTimeIntervalBetweenSamplesMillis:J
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_68

    .line 94
    .line 95
    sub-int/2addr v4, v1

    .line 96
    if-gt v0, v4, :cond_62

    .line 97
    .line 98
    goto :goto_1f

    .line 99
    :cond_62
    new-instance p0, Landroid/os/BadParcelableException;

    .line 100
    .line 101
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw p0

    .line 105
    :catchall_68
    move-exception p0

    .line 106
    goto :goto_72

    .line 107
    :cond_6a
    :try_start_6a
    new-instance p0, Landroid/os/BadParcelableException;

    .line 108
    .line 109
    const-string v2, "Parcelable too small"

    .line 110
    .line 111
    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    throw p0
    :try_end_72
    .catchall {:try_start_6a .. :try_end_72} :catchall_68

    .line 115
    :goto_72
    sub-int/2addr v4, v1

    .line 116
    if-le v0, v4, :cond_7b

    .line 117
    .line 118
    new-instance p0, Landroid/os/BadParcelableException;

    .line 119
    .line 120
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    throw p0

    .line 124
    :cond_7b
    add-int/2addr v0, v1

    .line 125
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 126
    .line 127
    .line 128
    throw p0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 1
    new-array p0, p1, [Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;

    .line 2
    .line 3
    return-object p0
.end method
