.class public abstract Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.super Landroid/net/http/internal/com/google/protobuf/ByteOutput;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$HeapNioEncoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;,
        Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;
    }
.end annotation


# static fields
.field public static final blacklist DEFAULT_BUFFER_SIZE:I = 0x1000

.field private static final blacklist HAS_UNSAFE_ARRAY_OPERATIONS:Z

.field public static final blacklist LITTLE_ENDIAN_32_SIZE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final blacklist logger:Ljava/util/logging/Logger;


# instance fields
.field private blacklist serializationDeterministic:Z

.field blacklist wrapper:Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetHAS_UNSAFE_ARRAY_OPERATIONS()Z
    .registers 1

    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 38
    const-class v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 39
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->hasUnsafeArrayOperations()Z

    move-result v0

    sput-boolean v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 204
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;-><init>()V

    return-void
.end method

.method public static blacklist computeBoolSize(IZ)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Z

    .line 575
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeBoolSizeNoTag(Z)I
    .registers 2
    .param p0, "unused"    # Z

    .line 793
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist computeByteArraySize(I[B)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # [B

    .line 608
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeByteArraySizeNoTag([B)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeByteArraySizeNoTag([B)I
    .registers 2
    .param p0, "value"    # [B

    .line 833
    array-length v0, p0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeByteBufferSize(ILjava/nio/ByteBuffer;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Ljava/nio/ByteBuffer;

    .line 616
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeByteBufferSizeNoTag(Ljava/nio/ByteBuffer;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeByteBufferSizeNoTag(Ljava/nio/ByteBuffer;)I
    .registers 2
    .param p0, "value"    # Ljava/nio/ByteBuffer;

    .line 838
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 600
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I
    .registers 2
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 828
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeDoubleSize(ID)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # D

    .line 568
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeDoubleSizeNoTag(D)I
    .registers 3
    .param p0, "unused"    # D

    .line 788
    const/16 v0, 0x8

    return v0
.end method

.method public static blacklist computeEnumSize(II)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I

    .line 584
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeEnumSizeNoTag(I)I
    .registers 2
    .param p0, "value"    # I

    .line 801
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeFixed32Size(II)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I

    .line 504
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeFixed32SizeNoTag(I)I
    .registers 2
    .param p0, "unused"    # I

    .line 734
    const/4 v0, 0x4

    return v0
.end method

.method public static blacklist computeFixed64Size(IJ)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J

    .line 544
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeFixed64SizeNoTag(J)I
    .registers 3
    .param p0, "unused"    # J

    .line 767
    const/16 v0, 0x8

    return v0
.end method

.method public static blacklist computeFloatSize(IF)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # F

    .line 560
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeFloatSizeNoTag(F)I
    .registers 2
    .param p0, "unused"    # F

    .line 780
    const/4 v0, 0x4

    return v0
.end method

.method public static blacklist computeGroupSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1034
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method static blacklist computeGroupSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p2, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1045
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeGroupSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeGroupSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)I
    .registers 2
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1052
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    return v0
.end method

.method static blacklist computeGroupSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 3
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p1, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1058
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v0

    return v0
.end method

.method public static blacklist computeInt32Size(II)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I

    .line 480
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeInt32SizeNoTag(I)I
    .registers 3
    .param p0, "value"    # I

    .line 679
    int-to-long v0, p0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v0

    return v0
.end method

.method public static blacklist computeInt64Size(IJ)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J

    .line 520
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeInt64SizeNoTag(J)I
    .registers 3
    .param p0, "value"    # J

    .line 747
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v0

    return v0
.end method

.method public static blacklist computeLazyFieldMessageSetExtensionSize(ILandroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    .line 662
    const/4 v0, 0x1

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 663
    invoke-static {v1, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 664
    const/4 v1, 0x3

    invoke-static {v1, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldSize(ILandroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v1

    add-int/2addr v0, v1

    .line 662
    return v0
.end method

.method public static blacklist computeLazyFieldSize(ILandroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    .line 624
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldSizeNoTag(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeLazyFieldSizeNoTag(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I
    .registers 2
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    .line 823
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->getSerializedSize()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method static blacklist computeLengthDelimitedFieldSize(I)I
    .registers 2
    .param p0, "fieldLength"    # I

    .line 847
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    add-int/2addr v0, p0

    return v0
.end method

.method public static blacklist computeMessageSetExtensionSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 640
    const/4 v0, 0x1

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 641
    invoke-static {v1, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 642
    const/4 v1, 0x3

    invoke-static {v1, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeMessageSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)I

    move-result v1

    add-int/2addr v0, v1

    .line 640
    return v0
.end method

.method public static blacklist computeMessageSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 632
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)I
    .registers 2
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 843
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method static blacklist computePreferredBufferSize(I)I
    .registers 2
    .param p0, "dataLength"    # I

    .line 59
    const/16 v0, 0x1000

    if-le p0, v0, :cond_5

    .line 60
    return v0

    .line 62
    :cond_5
    return p0
.end method

.method public static blacklist computeRawMessageSetExtensionSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 651
    const/4 v0, 0x1

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 652
    invoke-static {v1, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 653
    const/4 v1, 0x3

    invoke-static {v1, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILandroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v1

    add-int/2addr v0, v1

    .line 651
    return v0
.end method

.method public static blacklist computeRawVarint32Size(I)I
    .registers 2
    .param p0, "value"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1095
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeRawVarint64Size(J)I
    .registers 3
    .param p0, "value"    # J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1108
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v0

    return v0
.end method

.method public static blacklist computeSFixed32Size(II)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I

    .line 512
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeSFixed32SizeNoTag(I)I
    .registers 2
    .param p0, "unused"    # I

    .line 739
    const/4 v0, 0x4

    return v0
.end method

.method public static blacklist computeSFixed64Size(IJ)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J

    .line 552
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeSFixed64SizeNoTag(J)I
    .registers 3
    .param p0, "unused"    # J

    .line 772
    const/16 v0, 0x8

    return v0
.end method

.method public static blacklist computeSInt32Size(II)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I

    .line 496
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeSInt32SizeNoTag(I)I
    .registers 2
    .param p0, "value"    # I

    .line 729
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->encodeZigZag32(I)I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeSInt64Size(IJ)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J

    .line 536
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeSInt64SizeNoTag(J)I
    .registers 4
    .param p0, "value"    # J

    .line 762
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->encodeZigZag64(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v0

    return v0
.end method

.method public static blacklist computeStringSize(ILjava/lang/String;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Ljava/lang/String;

    .line 592
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeStringSizeNoTag(Ljava/lang/String;)I
    .registers 4
    .param p0, "value"    # Ljava/lang/String;

    .line 808
    :try_start_0
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result v0
    :try_end_4
    .catch Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_0 .. :try_end_4} :catch_5

    .line 813
    .local v0, "length":I
    goto :goto_e

    .line 809
    .end local v0    # "length":I
    :catch_5
    move-exception v0

    .line 811
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 812
    .local v1, "bytes":[B
    array-length v2, v1

    move v0, v2

    .line 815
    .end local v1    # "bytes":[B
    .local v0, "length":I
    :goto_e
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v1

    return v1
.end method

.method public static blacklist computeTagSize(I)I
    .registers 2
    .param p0, "fieldNumber"    # I

    .line 671
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    return v0
.end method

.method public static blacklist computeUInt32Size(II)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I

    .line 488
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeUInt32SizeNoTag(I)I
    .registers 3
    .param p0, "value"    # I

    .line 723
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    .line 724
    .local v0, "clz":I
    mul-int/lit8 v1, v0, 0x9

    rsub-int v1, v1, 0x160

    ushr-int/lit8 v1, v1, 0x6

    return v1
.end method

.method public static blacklist computeUInt64Size(IJ)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J

    .line 528
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static blacklist computeUInt64SizeNoTag(J)I
    .registers 4
    .param p0, "value"    # J

    .line 755
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v0

    .line 757
    .local v0, "clz":I
    mul-int/lit8 v1, v0, 0x9

    rsub-int v1, v1, 0x280

    ushr-int/lit8 v1, v1, 0x6

    return v1
.end method

.method public static blacklist encodeZigZag32(I)I
    .registers 3
    .param p0, "n"    # I

    .line 861
    shl-int/lit8 v0, p0, 0x1

    shr-int/lit8 v1, p0, 0x1f

    xor-int/2addr v0, v1

    return v0
.end method

.method public static blacklist encodeZigZag64(J)J
    .registers 6
    .param p0, "n"    # J

    .line 875
    const/4 v0, 0x1

    shl-long v0, p0, v0

    const/16 v2, 0x3f

    shr-long v2, p0, v2

    xor-long/2addr v0, v2

    return-wide v0
.end method

.method static blacklist newInstance(Landroid/net/http/internal/com/google/protobuf/ByteOutput;I)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 4
    .param p0, "byteOutput"    # Landroid/net/http/internal/com/google/protobuf/ByteOutput;
    .param p1, "bufferSize"    # I

    .line 196
    if-ltz p1, :cond_8

    .line 200
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteOutput;I)V

    return-object v0

    .line 197
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bufferSize must be positive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist newInstance(Ljava/io/OutputStream;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 2
    .param p0, "output"    # Ljava/io/OutputStream;

    .line 73
    const/16 v0, 0x1000

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newInstance(Ljava/io/OutputStream;I)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newInstance(Ljava/io/OutputStream;I)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 3
    .param p0, "output"    # Ljava/io/OutputStream;
    .param p1, "bufferSize"    # I

    .line 85
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;-><init>(Ljava/io/OutputStream;I)V

    return-object v0
.end method

.method public static blacklist newInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 3
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 111
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 112
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$HeapNioEncoder;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$HeapNioEncoder;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 114
    :cond_c
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_28

    .line 115
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 116
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newUnsafeInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v0

    goto :goto_27

    .line 117
    :cond_23
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newSafeInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v0

    .line 115
    :goto_27
    return-object v0

    .line 119
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ByteBuffer is read-only"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist newInstance(Ljava/nio/ByteBuffer;I)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 3
    .param p0, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p1, "unused"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 181
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newInstance([B)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 3
    .param p0, "flatArray"    # [B

    .line 95
    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newInstance([BII)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newInstance([BII)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 4
    .param p0, "flatArray"    # [B
    .param p1, "offset"    # I
    .param p2, "length"    # I

    .line 106
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;-><init>([BII)V

    return-object v0
.end method

.method static blacklist newSafeInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 2
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 129
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method static blacklist newUnsafeInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .registers 2
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 124
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method


# virtual methods
.method public final blacklist checkNoSpaceLeft()V
    .registers 3

    .line 899
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->spaceLeft()I

    move-result v0

    if-nez v0, :cond_7

    .line 902
    return-void

    .line 900
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Did not write as much data as expected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract blacklist flush()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist getTotalBytesWritten()I
.end method

.method final blacklist inefficientWriteStringNoTag(Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;)V
    .registers 6
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "cause"    # Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 961
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v2, "Converting ill-formed UTF-16. Your Protocol Buffer will not round trip correctly!"

    invoke-virtual {v0, v1, v2, p2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 970
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 972
    .local v0, "bytes":[B
    :try_start_f
    array-length v1, v0

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 973
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeLazy([BII)V
    :try_end_18
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_f .. :try_end_18} :catch_1a

    .line 976
    nop

    .line 977
    return-void

    .line 974
    :catch_1a
    move-exception v1

    .line 975
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v2, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method blacklist isSerializationDeterministic()Z
    .registers 2

    .line 166
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->serializationDeterministic:Z

    return v0
.end method

.method public abstract blacklist spaceLeft()I
.end method

.method public blacklist useDeterministicSerialization()V
    .registers 2

    .line 162
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->serializationDeterministic:Z

    .line 163
    return-void
.end method

.method public abstract blacklist write(B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist write(Ljava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist write([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeBool(IZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeBoolNoTag(Z)V
    .registers 3
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    int-to-byte v0, p1

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->write(B)V

    .line 423
    return-void
.end method

.method public abstract blacklist writeByteArray(I[B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeByteArray(I[BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeByteArrayNoTag([B)V
    .registers 4
    .param p1, "value"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 444
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeByteArrayNoTag([BII)V

    .line 445
    return-void
.end method

.method abstract blacklist writeByteArrayNoTag([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeByteBuffer(ILjava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeDouble(ID)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 265
    return-void
.end method

.method public final blacklist writeDoubleNoTag(D)V
    .registers 5
    .param p1, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 418
    return-void
.end method

.method public final blacklist writeEnum(II)V
    .registers 3
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 277
    return-void
.end method

.method public final blacklist writeEnumNoTag(I)V
    .registers 2
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 431
    return-void
.end method

.method public abstract blacklist writeFixed32(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeFixed32NoTag(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeFixed64(IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeFixed64NoTag(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeFloat(IF)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 260
    return-void
.end method

.method public final blacklist writeFloatNoTag(F)V
    .registers 3
    .param p1, "value"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 412
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 413
    return-void
.end method

.method public final blacklist writeGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 988
    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 989
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeGroupNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 990
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 991
    return-void
.end method

.method final blacklist writeGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1001
    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1002
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeGroupNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 1003
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1004
    return-void
.end method

.method public final blacklist writeGroupNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 2
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1013
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 1014
    return-void
.end method

.method final blacklist writeGroupNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 4
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p2, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1023
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->wrapper:Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;

    invoke-interface {p2, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 1024
    return-void
.end method

.method public abstract blacklist writeInt32(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeInt32NoTag(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeInt64(IJ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 237
    return-void
.end method

.method public final blacklist writeInt64NoTag(J)V
    .registers 3
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 389
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 390
    return-void
.end method

.method public abstract blacklist writeLazy(Ljava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeLazy([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeRawByte(B)V
    .registers 2
    .param p1, "value"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->write(B)V

    .line 310
    return-void
.end method

.method public final blacklist writeRawByte(I)V
    .registers 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    int-to-byte v0, p1

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->write(B)V

    .line 315
    return-void
.end method

.method public final blacklist writeRawBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    invoke-virtual {p1, p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 330
    return-void
.end method

.method public abstract blacklist writeRawBytes(Ljava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeRawBytes([B)V
    .registers 4
    .param p1, "value"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 319
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->write([BII)V

    .line 320
    return-void
.end method

.method public final blacklist writeRawBytes([BII)V
    .registers 4
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->write([BII)V

    .line 325
    return-void
.end method

.method public final blacklist writeRawLittleEndian32(I)V
    .registers 2
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1119
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 1120
    return-void
.end method

.method public final blacklist writeRawLittleEndian64(J)V
    .registers 3
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1130
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 1131
    return-void
.end method

.method public abstract blacklist writeRawMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final blacklist writeRawVarint32(I)V
    .registers 2
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1070
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1071
    return-void
.end method

.method public final blacklist writeRawVarint64(J)V
    .registers 3
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1081
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 1082
    return-void
.end method

.method public final blacklist writeSFixed32(II)V
    .registers 3
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 232
    return-void
.end method

.method public final blacklist writeSFixed32NoTag(I)V
    .registers 2
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 385
    return-void
.end method

.method public final blacklist writeSFixed64(IJ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 255
    return-void
.end method

.method public final blacklist writeSFixed64NoTag(J)V
    .registers 3
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 407
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 408
    return-void
.end method

.method public final blacklist writeSInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    invoke-static {p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->encodeZigZag32(I)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 223
    return-void
.end method

.method public final blacklist writeSInt32NoTag(I)V
    .registers 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 375
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->encodeZigZag32(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 376
    return-void
.end method

.method public final blacklist writeSInt64(IJ)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    invoke-static {p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->encodeZigZag64(J)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 246
    return-void
.end method

.method public final blacklist writeSInt64NoTag(J)V
    .registers 5
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 398
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->encodeZigZag64(J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 399
    return-void
.end method

.method public abstract blacklist writeString(ILjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeStringNoTag(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeTag(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeUInt32(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeUInt32NoTag(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeUInt64(IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeUInt64NoTag(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
