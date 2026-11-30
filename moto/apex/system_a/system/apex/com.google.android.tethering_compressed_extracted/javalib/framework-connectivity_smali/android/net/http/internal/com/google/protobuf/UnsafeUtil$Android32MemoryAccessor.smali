.class final Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$Android32MemoryAccessor;
.super Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$MemoryAccessor;
.source "UnsafeUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Android32MemoryAccessor"
.end annotation


# static fields
.field private static final blacklist SMALL_ADDRESS_MASK:J = -0x1L


# direct methods
.method constructor blacklist <init>(Lsun/misc/Unsafe;)V
    .registers 2
    .param p1, "unsafe"    # Lsun/misc/Unsafe;

    .line 851
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$MemoryAccessor;-><init>(Lsun/misc/Unsafe;)V

    .line 852
    return-void
.end method

.method private static blacklist smallAddress(J)I
    .registers 4
    .param p0, "address"    # J

    .line 847
    const-wide/16 v0, -0x1

    and-long/2addr v0, p0

    long-to-int v0, v0

    return v0
.end method


# virtual methods
.method public blacklist copyMemory(J[BJJ)V
    .registers 9
    .param p1, "srcOffset"    # J
    .param p3, "target"    # [B
    .param p4, "targetIndex"    # J
    .param p6, "length"    # J

    .line 956
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist copyMemory([BJJJ)V
    .registers 9
    .param p1, "src"    # [B
    .param p2, "srcIndex"    # J
    .param p4, "targetOffset"    # J
    .param p6, "length"    # J

    .line 961
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getBoolean(Ljava/lang/Object;J)Z
    .registers 5
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J

    .line 883
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz v0, :cond_9

    .line 884
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smgetBooleanBigEndian(Ljava/lang/Object;J)Z

    move-result v0

    return v0

    .line 886
    :cond_9
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smgetBooleanLittleEndian(Ljava/lang/Object;J)Z

    move-result v0

    return v0
.end method

.method public blacklist getByte(J)B
    .registers 4
    .param p1, "address"    # J

    .line 926
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getByte(Ljava/lang/Object;J)B
    .registers 5
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J

    .line 865
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz v0, :cond_9

    .line 866
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smgetByteBigEndian(Ljava/lang/Object;J)B

    move-result v0

    return v0

    .line 868
    :cond_9
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smgetByteLittleEndian(Ljava/lang/Object;J)B

    move-result v0

    return v0
.end method

.method public blacklist getDouble(Ljava/lang/Object;J)D
    .registers 6
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J

    .line 911
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$Android32MemoryAccessor;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getFloat(Ljava/lang/Object;J)F
    .registers 5
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J

    .line 901
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$Android32MemoryAccessor;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public blacklist getInt(J)I
    .registers 4
    .param p1, "address"    # J

    .line 936
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getLong(J)J
    .registers 4
    .param p1, "address"    # J

    .line 946
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getStaticObject(Ljava/lang/reflect/Field;)Ljava/lang/Object;
    .registers 4
    .param p1, "field"    # Ljava/lang/reflect/Field;

    .line 857
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_5} :catch_6

    return-object v0

    .line 858
    :catch_6
    move-exception v1

    .line 859
    .local v1, "e":Ljava/lang/IllegalAccessException;
    return-object v0
.end method

.method public blacklist putBoolean(Ljava/lang/Object;JZ)V
    .registers 6
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J
    .param p4, "value"    # Z

    .line 892
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz v0, :cond_8

    .line 893
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smputBooleanBigEndian(Ljava/lang/Object;JZ)V

    goto :goto_b

    .line 895
    :cond_8
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smputBooleanLittleEndian(Ljava/lang/Object;JZ)V

    .line 897
    :goto_b
    return-void
.end method

.method public blacklist putByte(JB)V
    .registers 5
    .param p1, "address"    # J
    .param p3, "value"    # B

    .line 931
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist putByte(Ljava/lang/Object;JB)V
    .registers 6
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J
    .param p4, "value"    # B

    .line 874
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz v0, :cond_8

    .line 875
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smputByteBigEndian(Ljava/lang/Object;JB)V

    goto :goto_b

    .line 877
    :cond_8
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->-$$Nest$smputByteLittleEndian(Ljava/lang/Object;JB)V

    .line 879
    :goto_b
    return-void
.end method

.method public blacklist putDouble(Ljava/lang/Object;JD)V
    .registers 12
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J
    .param p4, "value"    # D

    .line 916
    invoke-static {p4, p5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    .end local p1    # "target":Ljava/lang/Object;
    .end local p2    # "offset":J
    .local v1, "target":Ljava/lang/Object;
    .local v2, "offset":J
    invoke-virtual/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$Android32MemoryAccessor;->putLong(Ljava/lang/Object;JJ)V

    .line 917
    return-void
.end method

.method public blacklist putFloat(Ljava/lang/Object;JF)V
    .registers 6
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "offset"    # J
    .param p4, "value"    # F

    .line 906
    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil$Android32MemoryAccessor;->putInt(Ljava/lang/Object;JI)V

    .line 907
    return-void
.end method

.method public blacklist putInt(JI)V
    .registers 5
    .param p1, "address"    # J
    .param p3, "value"    # I

    .line 941
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist putLong(JJ)V
    .registers 6
    .param p1, "address"    # J
    .param p3, "value"    # J

    .line 951
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist supportsUnsafeByteBufferOperations()Z
    .registers 2

    .line 921
    const/4 v0, 0x0

    return v0
.end method
