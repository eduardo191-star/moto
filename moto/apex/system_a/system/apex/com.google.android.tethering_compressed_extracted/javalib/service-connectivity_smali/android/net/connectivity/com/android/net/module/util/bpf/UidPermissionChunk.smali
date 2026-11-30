.class public Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "UidPermissionChunk.java"


# static fields
.field public static final CHUNK_INT64_COUNT:I = 0x80

.field public static final CHUNK_UID_COUNT:I = 0xa80

.field public static final PERMISSION_BIT_ACCESS_LOCAL_NETWORK:I = 0x1

.field public static final PERMISSION_BIT_NONE:I = 0x0

.field public static final PERMISSION_BIT_NO_INTERNET:I = 0x4

.field public static final PERMISSION_BIT_UPDATE_DEVICE_STATS:I = 0x2

.field public static final PERMISSION_COUNT:I = 0x3

.field public static final UIDS_PER_INT64:I = 0x15

.field public static final UID_PERMISSION_MASK:J = 0x7L


# instance fields
.field public final val:[J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x80
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S64Array:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>([J)V
    .registers 2

    .line 53
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 54
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->val:[J

    return-void
.end method

.method public static getChunkId(I)I
    .registers 1

    .line 61
    div-int/lit16 p0, p0, 0xa80

    return p0
.end method

.method public static getIndex(I)I
    .registers 1

    .line 69
    div-int/lit8 p0, p0, 0x15

    rem-int/lit16 p0, p0, 0x80

    return p0
.end method

.method public static getShift(I)I
    .registers 1

    .line 77
    rem-int/lit8 p0, p0, 0x15

    mul-int/lit8 p0, p0, 0x3

    and-int/lit8 p0, p0, 0x3f

    return p0
.end method
