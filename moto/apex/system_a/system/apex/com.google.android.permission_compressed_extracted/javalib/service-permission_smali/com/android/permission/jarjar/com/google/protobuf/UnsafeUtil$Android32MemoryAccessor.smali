.class final Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$Android32MemoryAccessor;
.super Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$MemoryAccessor;
.source "UnsafeUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Android32MemoryAccessor"
.end annotation


# direct methods
.method constructor <init>(Lsun/misc/Unsafe;)V
    .registers 2

    .line 851
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$MemoryAccessor;-><init>(Lsun/misc/Unsafe;)V

    return-void
.end method


# virtual methods
.method public getBoolean(Ljava/lang/Object;J)Z
    .registers 4

    .line 883
    sget-boolean p0, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz p0, :cond_9

    .line 884
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBooleanBigEndian(Ljava/lang/Object;J)Z
    invoke-static {p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$600(Ljava/lang/Object;J)Z

    move-result p0

    return p0

    .line 886
    :cond_9
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getBooleanLittleEndian(Ljava/lang/Object;J)Z
    invoke-static {p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$700(Ljava/lang/Object;J)Z

    move-result p0

    return p0
.end method

.method public getByte(Ljava/lang/Object;J)B
    .registers 4

    .line 865
    sget-boolean p0, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz p0, :cond_9

    .line 866
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getByteBigEndian(Ljava/lang/Object;J)B
    invoke-static {p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$200(Ljava/lang/Object;J)B

    move-result p0

    return p0

    .line 868
    :cond_9
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getByteLittleEndian(Ljava/lang/Object;J)B
    invoke-static {p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$300(Ljava/lang/Object;J)B

    move-result p0

    return p0
.end method

.method public getDouble(Ljava/lang/Object;J)D
    .registers 4

    .line 911
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$MemoryAccessor;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    return-wide p0
.end method

.method public getFloat(Ljava/lang/Object;J)F
    .registers 4

    .line 901
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$MemoryAccessor;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public putBoolean(Ljava/lang/Object;JZ)V
    .registers 5

    .line 892
    sget-boolean p0, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz p0, :cond_8

    .line 893
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putBooleanBigEndian(Ljava/lang/Object;JZ)V
    invoke-static {p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$800(Ljava/lang/Object;JZ)V

    return-void

    .line 895
    :cond_8
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putBooleanLittleEndian(Ljava/lang/Object;JZ)V
    invoke-static {p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$900(Ljava/lang/Object;JZ)V

    return-void
.end method

.method public putByte(Ljava/lang/Object;JB)V
    .registers 5

    .line 874
    sget-boolean p0, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    if-eqz p0, :cond_8

    .line 875
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putByteBigEndian(Ljava/lang/Object;JB)V
    invoke-static {p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$400(Ljava/lang/Object;JB)V

    return-void

    .line 877
    :cond_8
    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putByteLittleEndian(Ljava/lang/Object;JB)V
    invoke-static {p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->access$500(Ljava/lang/Object;JB)V

    return-void
.end method

.method public putDouble(Ljava/lang/Object;JD)V
    .registers 6

    .line 916
    invoke-static {p4, p5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p4

    invoke-virtual/range {p0 .. p5}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$MemoryAccessor;->putLong(Ljava/lang/Object;JJ)V

    return-void
.end method

.method public putFloat(Ljava/lang/Object;JF)V
    .registers 5

    .line 906
    invoke-static {p4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil$MemoryAccessor;->putInt(Ljava/lang/Object;JI)V

    return-void
.end method

.method public supportsUnsafeByteBufferOperations()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method
