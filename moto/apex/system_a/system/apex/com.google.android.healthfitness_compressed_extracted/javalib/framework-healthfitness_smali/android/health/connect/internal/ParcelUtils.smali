.class public final Landroid/health/connect/internal/ParcelUtils;
.super Ljava/lang/Object;
.source "ParcelUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;
    }
.end annotation


# static fields
.field public static final blacklist IPC_PARCEL_LIMIT:I

.field private static final blacklist TAG:Ljava/lang/String; = "HealthConnectParcelUtils"

.field public static final blacklist USING_PARCEL:I = 0x1

.field public static final blacklist USING_SHARED_MEMORY:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    invoke-static {}, Landroid/os/IBinder;->getSuggestedMaxIpcSizeBytes()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sput v0, Landroid/health/connect/internal/ParcelUtils;->IPC_PARCEL_LIMIT:I

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getParcelForSharedMemoryIfRequired(Landroid/os/Parcel;)Landroid/os/Parcel;
    .registers 8
    .param p0, "in"    # Landroid/os/Parcel;

    .line 49
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 50
    .local v0, "parcelType":I
    if-nez v0, :cond_5a

    .line 51
    :try_start_6
    sget-object v1, Landroid/os/SharedMemory;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/SharedMemory;
    :try_end_e
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_e} :catch_53

    .line 52
    .local v1, "memory":Landroid/os/SharedMemory;
    :try_start_e
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 53
    .local v2, "dataParcel":Landroid/os/Parcel;
    invoke-virtual {v1}, Landroid/os/SharedMemory;->mapReadOnly()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 54
    .local v3, "buffer":Ljava/nio/ByteBuffer;
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->reduceParcelMarshallingCopies()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_30

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x24

    if-lt v4, v6, :cond_30

    invoke-static {}, Landroid/health/connect/internal/ParcelUtils$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v4

    const v6, 0x36ee81

    if-lt v4, v6, :cond_30

    .line 57
    invoke-virtual {v2, v3}, Landroid/os/Parcel;->unmarshall(Ljava/nio/ByteBuffer;)V

    goto :goto_3d

    .line 59
    :cond_30
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    new-array v4, v4, [B

    .line 60
    .local v4, "payload":[B
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 61
    array-length v6, v4

    invoke-virtual {v2, v4, v5, v6}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 63
    .end local v4    # "payload":[B
    :goto_3d
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->setDataPosition(I)V
    :try_end_40
    .catchall {:try_start_e .. :try_end_40} :catchall_47

    .line 64
    nop

    .line 65
    if-eqz v1, :cond_46

    :try_start_43
    invoke-virtual {v1}, Landroid/os/SharedMemory;->close()V
    :try_end_46
    .catch Landroid/system/ErrnoException; {:try_start_43 .. :try_end_46} :catch_53

    .line 64
    :cond_46
    return-object v2

    .line 51
    .end local v2    # "dataParcel":Landroid/os/Parcel;
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :catchall_47
    move-exception v2

    if-eqz v1, :cond_52

    :try_start_4a
    invoke-virtual {v1}, Landroid/os/SharedMemory;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_4e

    goto :goto_52

    :catchall_4e
    move-exception v3

    :try_start_4f
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "parcelType":I
    .end local p0    # "in":Landroid/os/Parcel;
    :cond_52
    :goto_52
    throw v2
    :try_end_53
    .catch Landroid/system/ErrnoException; {:try_start_4f .. :try_end_53} :catch_53

    .line 65
    .end local v1    # "memory":Landroid/os/SharedMemory;
    .restart local v0    # "parcelType":I
    .restart local p0    # "in":Landroid/os/Parcel;
    :catch_53
    move-exception v1

    .line 66
    .local v1, "e":Landroid/system/ErrnoException;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 69
    .end local v1    # "e":Landroid/system/ErrnoException;
    :cond_5a
    return-object p0
.end method

.method public static blacklist getSharedMemoryForParcel(Landroid/os/Parcel;)Landroid/os/SharedMemory;
    .registers 7
    .param p0, "dataParcel"    # Landroid/os/Parcel;

    .line 74
    :try_start_0
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->reduceParcelMarshallingCopies()Z

    move-result v0
    :try_end_4
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_4} :catch_46

    const-string v1, "RecordsParcelSharedMemory"

    if-eqz v0, :cond_33

    :try_start_8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x24

    if-lt v0, v2, :cond_33

    invoke-static {}, Landroid/health/connect/internal/ParcelUtils$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v2, 0x36ee81

    if-lt v0, v2, :cond_33

    .line 77
    nop

    .line 78
    invoke-virtual {p0}, Landroid/os/Parcel;->dataSize()I

    move-result v0

    invoke-static {v1, v0}, Landroid/os/SharedMemory;->create(Ljava/lang/String;I)Landroid/os/SharedMemory;

    move-result-object v0

    .line 79
    .local v0, "sharedMemory":Landroid/os/SharedMemory;
    invoke-virtual {v0}, Landroid/os/SharedMemory;->mapReadWrite()Ljava/nio/ByteBuffer;

    move-result-object v2
    :try_end_24
    .catch Landroid/system/ErrnoException; {:try_start_8 .. :try_end_24} :catch_46

    .line 81
    .local v2, "buffer":Ljava/nio/ByteBuffer;
    :try_start_24
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->marshall(Ljava/nio/ByteBuffer;)V
    :try_end_27
    .catch Ljava/nio/BufferOverflowException; {:try_start_24 .. :try_end_27} :catch_28
    .catch Landroid/system/ErrnoException; {:try_start_24 .. :try_end_27} :catch_46

    .line 82
    return-object v0

    .line 83
    :catch_28
    move-exception v3

    .line 84
    .local v3, "e":Ljava/nio/BufferOverflowException;
    :try_start_29
    const-string v4, "HealthConnectParcelUtils"

    const-string v5, "Failed to marshall directly into ByteBuffer"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    invoke-virtual {v0}, Landroid/os/SharedMemory;->close()V

    .line 91
    .end local v0    # "sharedMemory":Landroid/os/SharedMemory;
    .end local v2    # "buffer":Ljava/nio/ByteBuffer;
    .end local v3    # "e":Ljava/nio/BufferOverflowException;
    :cond_33
    invoke-virtual {p0}, Landroid/os/Parcel;->marshall()[B

    move-result-object v0

    .line 92
    .local v0, "data":[B
    array-length v2, v0

    .line 93
    invoke-static {v1, v2}, Landroid/os/SharedMemory;->create(Ljava/lang/String;I)Landroid/os/SharedMemory;

    move-result-object v1

    .line 94
    .local v1, "sharedMemory":Landroid/os/SharedMemory;
    invoke-virtual {v1}, Landroid/os/SharedMemory;->mapReadWrite()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 95
    .restart local v2    # "buffer":Ljava/nio/ByteBuffer;
    array-length v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_45
    .catch Landroid/system/ErrnoException; {:try_start_29 .. :try_end_45} :catch_46

    .line 96
    return-object v1

    .line 97
    .end local v0    # "data":[B
    .end local v1    # "sharedMemory":Landroid/os/SharedMemory;
    .end local v2    # "buffer":Ljava/nio/ByteBuffer;
    :catch_46
    move-exception v0

    .line 98
    .local v0, "e":Landroid/system/ErrnoException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist putToRequiredMemory(Landroid/os/Parcel;ILandroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;)V
    .registers 8
    .param p0, "dest"    # Landroid/os/Parcel;
    .param p1, "flags"    # I
    .param p2, "parcelRunnable"    # Landroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;

    .line 108
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 110
    .local v0, "dataParcel":Landroid/os/Parcel;
    :try_start_4
    invoke-interface {p2, v0}, Landroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;->writeToParcel(Landroid/os/Parcel;)V

    .line 111
    invoke-virtual {v0}, Landroid/os/Parcel;->dataSize()I

    move-result v1

    .line 122
    .local v1, "dataParcelSize":I
    sget v2, Landroid/health/connect/internal/ParcelUtils;->IPC_PARCEL_LIMIT:I

    if-le v1, v2, :cond_2c

    .line 123
    invoke-static {v0}, Landroid/health/connect/internal/ParcelUtils;->getSharedMemoryForParcel(Landroid/os/Parcel;)Landroid/os/SharedMemory;

    move-result-object v2
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_38

    .line 124
    .local v2, "sharedMemory":Landroid/os/SharedMemory;
    const/4 v3, 0x0

    :try_start_14
    invoke-virtual {p0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    invoke-virtual {v2, p0, p1}, Landroid/os/SharedMemory;->writeToParcel(Landroid/os/Parcel;I)V
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_20

    .line 126
    if-eqz v2, :cond_1f

    :try_start_1c
    invoke-virtual {v2}, Landroid/os/SharedMemory;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_38

    .line 123
    .end local v2    # "sharedMemory":Landroid/os/SharedMemory;
    :cond_1f
    goto :goto_33

    .restart local v2    # "sharedMemory":Landroid/os/SharedMemory;
    :catchall_20
    move-exception v3

    if-eqz v2, :cond_2b

    :try_start_23
    invoke-virtual {v2}, Landroid/os/SharedMemory;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v4

    :try_start_28
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "dataParcel":Landroid/os/Parcel;
    .end local p0    # "dest":Landroid/os/Parcel;
    .end local p1    # "flags":I
    .end local p2    # "parcelRunnable":Landroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;
    :cond_2b
    :goto_2b
    throw v3

    .line 128
    .end local v2    # "sharedMemory":Landroid/os/SharedMemory;
    .restart local v0    # "dataParcel":Landroid/os/Parcel;
    .restart local p0    # "dest":Landroid/os/Parcel;
    .restart local p1    # "flags":I
    .restart local p2    # "parcelRunnable":Landroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;
    :cond_2c
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    invoke-interface {p2, p0}, Landroid/health/connect/internal/ParcelUtils$IPutToParcelRunnable;->writeToParcel(Landroid/os/Parcel;)V
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_38

    .line 132
    .end local v1    # "dataParcelSize":I
    :goto_33
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 133
    nop

    .line 134
    return-void

    .line 132
    :catchall_38
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 133
    throw v1
.end method
