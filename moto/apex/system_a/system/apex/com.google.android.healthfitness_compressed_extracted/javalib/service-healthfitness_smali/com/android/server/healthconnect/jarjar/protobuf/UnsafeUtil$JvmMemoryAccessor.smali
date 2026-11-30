.class public final Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final synthetic $r8$classId:I

.field public final unsafe:Lsun/misc/Unsafe;


# direct methods
.method public constructor <init>(Lsun/misc/Unsafe;I)V
    .registers 3

    .line 1
    iput p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final getBoolean(Ljava/lang/Object;J)Z
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_38

    .line 4
    .line 5
    .line 6
    sget-boolean p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    const/4 v1, 0x1

    .line 10
    if-eqz p0, :cond_13

    .line 11
    .line 12
    invoke-static {p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteBigEndian(Ljava/lang/Object;J)B

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-eqz p0, :cond_1a

    .line 17
    .line 18
    :goto_11
    move v0, v1

    .line 19
    goto :goto_1a

    .line 20
    :cond_13
    invoke-static {p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteLittleEndian(Ljava/lang/Object;J)B

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-eqz p0, :cond_1a

    .line 25
    .line 26
    goto :goto_11

    .line 27
    :cond_1a
    :goto_1a
    return v0

    .line 28
    :pswitch_1b
    sget-boolean p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    const/4 v1, 0x1

    .line 32
    if-eqz p0, :cond_29

    .line 33
    .line 34
    invoke-static {p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteBigEndian(Ljava/lang/Object;J)B

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    if-eqz p0, :cond_30

    .line 39
    .line 40
    :goto_27
    move v0, v1

    .line 41
    goto :goto_30

    .line 42
    :cond_29
    invoke-static {p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteLittleEndian(Ljava/lang/Object;J)B

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-eqz p0, :cond_30

    .line 47
    .line 48
    goto :goto_27

    .line 49
    :cond_30
    :goto_30
    return v0

    .line 50
    :pswitch_31
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 51
    .line 52
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getBoolean(Ljava/lang/Object;J)Z

    .line 53
    .line 54
    .line 55
    move-result p0

    .line 56
    return p0

    .line 57
    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_31
        :pswitch_1b
    .end packed-switch
.end method

.method public final getDouble(Ljava/lang/Object;J)D
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_22

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 7
    .line 8
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 9
    .line 10
    .line 11
    move-result-wide p0

    .line 12
    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 13
    .line 14
    .line 15
    move-result-wide p0

    .line 16
    return-wide p0

    .line 17
    :pswitch_10
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 18
    .line 19
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 20
    .line 21
    .line 22
    move-result-wide p0

    .line 23
    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 24
    .line 25
    .line 26
    move-result-wide p0

    .line 27
    return-wide p0

    .line 28
    :pswitch_1b
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 29
    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getDouble(Ljava/lang/Object;J)D

    .line 31
    .line 32
    .line 33
    move-result-wide p0

    .line 34
    return-wide p0

    .line 35
    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_10
    .end packed-switch
.end method

.method public final getFloat(Ljava/lang/Object;J)F
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_22

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 7
    .line 8
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    return p0

    .line 17
    :pswitch_10
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 18
    .line 19
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    return p0

    .line 28
    :pswitch_1b
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 29
    .line 30
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getFloat(Ljava/lang/Object;J)F

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    return p0

    .line 35
    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_10
    .end packed-switch
.end method

.method public final putBoolean(Ljava/lang/Object;JZ)V
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_28

    .line 4
    .line 5
    .line 6
    sget-boolean p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    int-to-byte p0, p4

    .line 11
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteBigEndian(Ljava/lang/Object;JB)V

    .line 12
    .line 13
    .line 14
    goto :goto_12

    .line 15
    :cond_e
    int-to-byte p0, p4

    .line 16
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteLittleEndian(Ljava/lang/Object;JB)V

    .line 17
    .line 18
    .line 19
    :goto_12
    return-void

    .line 20
    :pswitch_13
    sget-boolean p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 21
    .line 22
    if-eqz p0, :cond_1c

    .line 23
    .line 24
    int-to-byte p0, p4

    .line 25
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteBigEndian(Ljava/lang/Object;JB)V

    .line 26
    .line 27
    .line 28
    goto :goto_20

    .line 29
    :cond_1c
    int-to-byte p0, p4

    .line 30
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteLittleEndian(Ljava/lang/Object;JB)V

    .line 31
    .line 32
    .line 33
    :goto_20
    return-void

    .line 34
    :pswitch_21
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 35
    .line 36
    invoke-virtual {p0, p1, p2, p3, p4}, Lsun/misc/Unsafe;->putBoolean(Ljava/lang/Object;JZ)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    nop

    .line 41
    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_21
        :pswitch_13
    .end packed-switch
.end method

.method public final putDouble(Ljava/lang/Object;JD)V
    .registers 12

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_24

    .line 4
    .line 5
    .line 6
    invoke-static {p4, p5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 7
    .line 8
    .line 9
    move-result-wide p4

    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 11
    .line 12
    invoke-virtual/range {p0 .. p5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_f
    move-object v1, p1

    .line 17
    move-wide v2, p2

    .line 18
    invoke-static {p4, p5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 19
    .line 20
    .line 21
    move-result-wide v4

    .line 22
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 23
    .line 24
    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_1b
    move-object v1, p1

    .line 29
    move-wide v2, p2

    .line 30
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 31
    .line 32
    move-wide v4, p4

    .line 33
    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putDouble(Ljava/lang/Object;JD)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_f
    .end packed-switch
.end method

.method public final putFloat(Ljava/lang/Object;JF)V
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_20

    .line 4
    .line 5
    .line 6
    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 7
    .line 8
    .line 9
    move-result p4

    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 11
    .line 12
    invoke-virtual {p0, p1, p2, p3, p4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_f
    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 17
    .line 18
    .line 19
    move-result p4

    .line 20
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 21
    .line 22
    invoke-virtual {p0, p1, p2, p3, p4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_19
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 27
    .line 28
    invoke-virtual {p0, p1, p2, p3, p4}, Lsun/misc/Unsafe;->putFloat(Ljava/lang/Object;JF)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_19
        :pswitch_f
    .end packed-switch
.end method

.method public final supportsUnsafeArrayOperations$com$android$server$healthconnect$jarjar$protobuf$UnsafeUtil$MemoryAccessor()Z
    .registers 10

    .line 1
    const-class v0, Ljava/lang/Object;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez p0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    const-string v2, "objectFieldOffset"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    new-array v4, v3, [Ljava/lang/Class;

    .line 17
    .line 18
    const-class v5, Ljava/lang/reflect/Field;

    .line 19
    .line 20
    aput-object v5, v4, v1

    .line 21
    .line 22
    invoke-virtual {p0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 23
    .line 24
    .line 25
    const-string v2, "arrayBaseOffset"

    .line 26
    .line 27
    new-array v4, v3, [Ljava/lang/Class;

    .line 28
    .line 29
    const-class v5, Ljava/lang/Class;

    .line 30
    .line 31
    aput-object v5, v4, v1

    .line 32
    .line 33
    invoke-virtual {p0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 34
    .line 35
    .line 36
    const-string v2, "arrayIndexScale"

    .line 37
    .line 38
    new-array v4, v3, [Ljava/lang/Class;

    .line 39
    .line 40
    const-class v5, Ljava/lang/Class;

    .line 41
    .line 42
    aput-object v5, v4, v1

    .line 43
    .line 44
    invoke-virtual {p0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 45
    .line 46
    .line 47
    const-string v2, "getInt"

    .line 48
    .line 49
    const/4 v4, 0x2

    .line 50
    new-array v5, v4, [Ljava/lang/Class;

    .line 51
    .line 52
    aput-object v0, v5, v1

    .line 53
    .line 54
    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 55
    .line 56
    aput-object v6, v5, v3

    .line 57
    .line 58
    invoke-virtual {p0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 59
    .line 60
    .line 61
    const-string v2, "putInt"

    .line 62
    .line 63
    const/4 v5, 0x3

    .line 64
    new-array v7, v5, [Ljava/lang/Class;

    .line 65
    .line 66
    aput-object v0, v7, v1

    .line 67
    .line 68
    aput-object v6, v7, v3

    .line 69
    .line 70
    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 71
    .line 72
    aput-object v8, v7, v4

    .line 73
    .line 74
    invoke-virtual {p0, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 75
    .line 76
    .line 77
    const-string v2, "getLong"

    .line 78
    .line 79
    new-array v7, v4, [Ljava/lang/Class;

    .line 80
    .line 81
    aput-object v0, v7, v1

    .line 82
    .line 83
    aput-object v6, v7, v3

    .line 84
    .line 85
    invoke-virtual {p0, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 86
    .line 87
    .line 88
    const-string v2, "putLong"

    .line 89
    .line 90
    new-array v7, v5, [Ljava/lang/Class;

    .line 91
    .line 92
    aput-object v0, v7, v1

    .line 93
    .line 94
    aput-object v6, v7, v3

    .line 95
    .line 96
    aput-object v6, v7, v4

    .line 97
    .line 98
    invoke-virtual {p0, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 99
    .line 100
    .line 101
    const-string v2, "getObject"

    .line 102
    .line 103
    new-array v7, v4, [Ljava/lang/Class;

    .line 104
    .line 105
    aput-object v0, v7, v1

    .line 106
    .line 107
    aput-object v6, v7, v3

    .line 108
    .line 109
    invoke-virtual {p0, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 110
    .line 111
    .line 112
    const-string v2, "putObject"

    .line 113
    .line 114
    new-array v5, v5, [Ljava/lang/Class;

    .line 115
    .line 116
    aput-object v0, v5, v1

    .line 117
    .line 118
    aput-object v6, v5, v3

    .line 119
    .line 120
    aput-object v0, v5, v4

    .line 121
    .line 122
    invoke-virtual {p0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_7c
    .catchall {:try_start_8 .. :try_end_7c} :catchall_7d

    .line 123
    .line 124
    .line 125
    return v3

    .line 126
    :catchall_7d
    move-exception p0

    .line 127
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->access$000(Ljava/lang/Throwable;)V

    .line 128
    .line 129
    .line 130
    return v1
.end method
