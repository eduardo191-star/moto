.class public abstract Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;
.super Lcom/android/permission/jarjar/com/google/protobuf/ByteOutput;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;,
        Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;
    }
.end annotation


# static fields
.field private static final HAS_UNSAFE_ARRAY_OPERATIONS:Z

.field private static final logger:Ljava/util/logging/Logger;


# instance fields
.field private serializationDeterministic:Z

.field wrapper:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    const-class v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 39
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->hasUnsafeArrayOperations()Z

    move-result v0

    sput-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 204
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteOutput;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$1;)V
    .registers 2

    .line 37
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;-><init>()V

    return-void
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 37
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    return v0
.end method

.method public static computeBoolSize(IZ)I
    .registers 2

    .line 574
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeBoolSizeNoTag(Z)I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public static computeBytesSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I
    .registers 2

    .line 599
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeBytesSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)I
    .registers 1

    .line 829
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p0

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p0

    return p0
.end method

.method public static computeDoubleSize(ID)I
    .registers 3

    .line 567
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeDoubleSizeNoTag(D)I
    .registers 2

    .line 0
    const/16 p0, 0x8

    return p0
.end method

.method public static computeEnumSize(II)I
    .registers 2

    .line 583
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeEnumSizeNoTag(I)I
    .registers 1

    .line 803
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result p0

    return p0
.end method

.method public static computeFixed32Size(II)I
    .registers 2

    .line 503
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeFixed32SizeNoTag(I)I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public static computeFixed64Size(IJ)I
    .registers 3

    .line 543
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeFixed64SizeNoTag(J)I
    .registers 2

    .line 0
    const/16 p0, 0x8

    return p0
.end method

.method public static computeFloatSize(IF)I
    .registers 2

    .line 559
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeFloatSizeNoTag(F)I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public static computeInt32Size(II)I
    .registers 2

    .line 479
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeInt32SizeNoTag(I)I
    .registers 3

    int-to-long v0, p0

    .line 681
    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result p0

    return p0
.end method

.method public static computeInt64Size(IJ)I
    .registers 3

    .line 519
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeInt64SizeNoTag(J)I
    .registers 2

    .line 749
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result p0

    return p0
.end method

.method static computeLengthDelimitedFieldSize(I)I
    .registers 2

    .line 848
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    add-int/2addr v0, p0

    return v0
.end method

.method public static computeRawMessageSetExtensionSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I
    .registers 4

    const/4 v0, 0x1

    .line 652
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 653
    invoke-static {v1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    const/4 p0, 0x3

    .line 654
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public static computeSFixed32Size(II)I
    .registers 2

    .line 511
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeSFixed32SizeNoTag(I)I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public static computeSFixed64Size(IJ)I
    .registers 3

    .line 551
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeSFixed64SizeNoTag(J)I
    .registers 2

    .line 0
    const/16 p0, 0x8

    return p0
.end method

.method public static computeSInt32Size(II)I
    .registers 2

    .line 495
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeSInt32SizeNoTag(I)I
    .registers 1

    .line 731
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->encodeZigZag32(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result p0

    return p0
.end method

.method public static computeSInt64Size(IJ)I
    .registers 3

    .line 535
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeSInt64SizeNoTag(J)I
    .registers 2

    .line 764
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->encodeZigZag64(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result p0

    return p0
.end method

.method public static computeStringSize(ILjava/lang/String;)I
    .registers 2

    .line 591
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeStringSizeNoTag(Ljava/lang/String;)I
    .registers 2

    .line 810
    :try_start_0
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Lcom/android/permission/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_0 .. :try_end_4} :catch_5

    goto :goto_c

    .line 813
    :catch_5
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 814
    array-length p0, p0

    .line 817
    :goto_c
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p0

    return p0
.end method

.method public static computeTagSize(I)I
    .registers 2

    const/4 v0, 0x0

    .line 673
    invoke-static {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result p0

    return p0
.end method

.method public static computeUInt32Size(II)I
    .registers 2

    .line 487
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeUInt32SizeNoTag(I)I
    .registers 1

    .line 725
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x9

    rsub-int p0, p0, 0x160

    ushr-int/lit8 p0, p0, 0x6

    return p0
.end method

.method public static computeUInt64Size(IJ)I
    .registers 3

    .line 527
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static computeUInt64SizeNoTag(J)I
    .registers 2

    .line 757
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result p0

    mul-int/lit8 p0, p0, 0x9

    rsub-int p0, p0, 0x280

    ushr-int/lit8 p0, p0, 0x6

    return p0
.end method

.method public static encodeZigZag32(I)I
    .registers 2

    .line 0
    shl-int/lit8 v0, p0, 0x1

    shr-int/lit8 p0, p0, 0x1f

    xor-int/2addr p0, v0

    return p0
.end method

.method public static encodeZigZag64(J)J
    .registers 5

    .line 0
    const/4 v0, 0x1

    shl-long v0, p0, v0

    const/16 v2, 0x3f

    shr-long/2addr p0, v2

    xor-long/2addr p0, v0

    return-wide p0
.end method

.method public static newInstance([B)Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;
    .registers 3

    const/4 v0, 0x0

    .line 95
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->newInstance([BII)Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance([BII)Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;
    .registers 4

    .line 106
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;-><init>([BII)V

    return-object v0
.end method


# virtual methods
.method public final checkNoSpaceLeft()V
    .registers 2

    .line 900
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->spaceLeft()I

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 901
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Did not write as much data as expected."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method final inefficientWriteStringNoTag(Ljava/lang/String;Lcom/android/permission/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException;)V
    .registers 6

    .line 962
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v2, "Converting ill-formed UTF-16. Your Protocol Buffer will not round trip correctly!"

    invoke-virtual {v0, v1, v2, p2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 971
    sget-object p2, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 973
    :try_start_f
    array-length p2, p1

    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 974
    array-length p2, p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeLazy([BII)V
    :try_end_18
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_f .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 976
    new-instance p1, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method isSerializationDeterministic()Z
    .registers 1

    .line 166
    iget-boolean p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->serializationDeterministic:Z

    return p0
.end method

.method public abstract spaceLeft()I
.end method

.method public abstract write(B)V
.end method

.method public abstract writeBool(IZ)V
.end method

.method public final writeBoolNoTag(Z)V
    .registers 2

    int-to-byte p1, p1

    .line 422
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->write(B)V

    return-void
.end method

.method public abstract writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
.end method

.method public final writeDouble(ID)V
    .registers 4

    .line 264
    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    return-void
.end method

.method public final writeDoubleNoTag(D)V
    .registers 3

    .line 417
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    return-void
.end method

.method public final writeEnum(II)V
    .registers 3

    .line 276
    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    return-void
.end method

.method public final writeEnumNoTag(I)V
    .registers 2

    .line 430
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    return-void
.end method

.method public abstract writeFixed32(II)V
.end method

.method public abstract writeFixed32NoTag(I)V
.end method

.method public abstract writeFixed64(IJ)V
.end method

.method public abstract writeFixed64NoTag(J)V
.end method

.method public final writeFloat(IF)V
    .registers 3

    .line 259
    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    return-void
.end method

.method public final writeFloatNoTag(F)V
    .registers 2

    .line 412
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    return-void
.end method

.method public abstract writeInt32(II)V
.end method

.method public abstract writeInt32NoTag(I)V
.end method

.method public final writeInt64(IJ)V
    .registers 4

    .line 236
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    return-void
.end method

.method public final writeInt64NoTag(J)V
    .registers 3

    .line 389
    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    return-void
.end method

.method public abstract writeLazy([BII)V
.end method

.method public abstract writeMessageSetExtension(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V
.end method

.method public abstract writeRawMessageSetExtension(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
.end method

.method public final writeSFixed32(II)V
    .registers 3

    .line 231
    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    return-void
.end method

.method public final writeSFixed32NoTag(I)V
    .registers 2

    .line 384
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    return-void
.end method

.method public final writeSFixed64(IJ)V
    .registers 4

    .line 254
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    return-void
.end method

.method public final writeSFixed64NoTag(J)V
    .registers 3

    .line 407
    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    return-void
.end method

.method public final writeSInt32(II)V
    .registers 3

    .line 222
    invoke-static {p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->encodeZigZag32(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    return-void
.end method

.method public final writeSInt32NoTag(I)V
    .registers 2

    .line 375
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->encodeZigZag32(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    return-void
.end method

.method public final writeSInt64(IJ)V
    .registers 4

    .line 245
    invoke-static {p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->encodeZigZag64(J)J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    return-void
.end method

.method public final writeSInt64NoTag(J)V
    .registers 3

    .line 398
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->encodeZigZag64(J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    return-void
.end method

.method public abstract writeString(ILjava/lang/String;)V
.end method

.method public abstract writeTag(II)V
.end method

.method public abstract writeUInt32(II)V
.end method

.method public abstract writeUInt32NoTag(I)V
.end method

.method public abstract writeUInt64(IJ)V
.end method

.method public abstract writeUInt64NoTag(J)V
.end method
