.class public final Lcom/android/server/appsearch/isolated_storage_service/VmStartResult$1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 9

    .line 1
    new-instance p0, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    iput v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pStatusCode:I

    .line 8
    .line 9
    const-wide/16 v0, 0x0

    .line 10
    .line 11
    iput-wide v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pTotalLatencyMillis:J

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const/4 v2, 0x4

    .line 22
    const-string v3, "Overflow in the size of parcelable"

    .line 23
    .line 24
    const v4, 0x7fffffff

    .line 25
    .line 26
    .line 27
    if-lt v1, v2, :cond_5a

    .line 28
    .line 29
    :try_start_1c
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 30
    .line 31
    .line 32
    move-result v2
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_58

    .line 33
    sub-int/2addr v2, v0

    .line 34
    if-lt v2, v1, :cond_31

    .line 35
    .line 36
    sub-int/2addr v4, v1

    .line 37
    if-gt v0, v4, :cond_2b

    .line 38
    .line 39
    :goto_26
    add-int/2addr v0, v1

    .line 40
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 41
    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_2b
    new-instance p0, Landroid/os/BadParcelableException;

    .line 45
    .line 46
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p0

    .line 50
    :cond_31
    :try_start_31
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    iput v2, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pStatusCode:I

    .line 55
    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 57
    .line 58
    .line 59
    move-result v2
    :try_end_3b
    .catchall {:try_start_31 .. :try_end_3b} :catchall_58

    .line 60
    sub-int/2addr v2, v0

    .line 61
    if-lt v2, v1, :cond_48

    .line 62
    .line 63
    sub-int/2addr v4, v1

    .line 64
    if-gt v0, v4, :cond_42

    .line 65
    .line 66
    goto :goto_26

    .line 67
    :cond_42
    new-instance p0, Landroid/os/BadParcelableException;

    .line 68
    .line 69
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw p0

    .line 73
    :cond_48
    :try_start_48
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    .line 74
    .line 75
    .line 76
    move-result-wide v5

    .line 77
    iput-wide v5, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pTotalLatencyMillis:J
    :try_end_4e
    .catchall {:try_start_48 .. :try_end_4e} :catchall_58

    .line 78
    .line 79
    sub-int/2addr v4, v1

    .line 80
    if-gt v0, v4, :cond_52

    .line 81
    .line 82
    goto :goto_26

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
    :catchall_58
    move-exception p0

    .line 90
    goto :goto_62

    .line 91
    :cond_5a
    :try_start_5a
    new-instance p0, Landroid/os/BadParcelableException;

    .line 92
    .line 93
    const-string v2, "Parcelable too small"

    .line 94
    .line 95
    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    throw p0
    :try_end_62
    .catchall {:try_start_5a .. :try_end_62} :catchall_58

    .line 99
    :goto_62
    sub-int/2addr v4, v1

    .line 100
    if-le v0, v4, :cond_6b

    .line 101
    .line 102
    new-instance p0, Landroid/os/BadParcelableException;

    .line 103
    .line 104
    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    throw p0

    .line 108
    :cond_6b
    add-int/2addr v0, v1

    .line 109
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 110
    .line 111
    .line 112
    throw p0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 1
    new-array p0, p1, [Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;

    .line 2
    .line 3
    return-object p0
.end method
