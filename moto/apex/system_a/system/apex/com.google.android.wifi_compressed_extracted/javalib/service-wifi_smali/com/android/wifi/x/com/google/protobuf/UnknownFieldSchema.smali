.class abstract Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;
.super Ljava/lang/Object;
.source "UnknownFieldSchema.java"


# static fields
.field private static volatile recursionLimit:I = 0x64


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final mergeFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;I)V
    .registers 6

    .line 108
    :cond_0
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->getFieldNumber()I

    move-result v0

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_f

    .line 109
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;I)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_f
    return-void
.end method


# virtual methods
.method abstract addFixed32(Ljava/lang/Object;II)V
.end method

.method abstract addFixed64(Ljava/lang/Object;IJ)V
.end method

.method abstract addGroup(Ljava/lang/Object;ILjava/lang/Object;)V
.end method

.method abstract addLengthDelimited(Ljava/lang/Object;ILcom/android/wifi/x/com/google/protobuf/ByteString;)V
.end method

.method abstract addVarint(Ljava/lang/Object;IJ)V
.end method

.method abstract getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method abstract getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method abstract getSerializedSize(Ljava/lang/Object;)I
.end method

.method abstract getSerializedSizeAsMessageSet(Ljava/lang/Object;)I
.end method

.method abstract makeImmutable(Ljava/lang/Object;)V
.end method

.method abstract merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method final mergeOneFieldFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;I)Z
    .registers 9

    .line 66
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->getTag()I

    move-result v0

    .line 67
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 68
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_6b

    if-eq v0, v2, :cond_63

    const/4 v3, 0x2

    if-eq v0, v3, :cond_5b

    const/4 v3, 0x3

    const/4 v4, 0x4

    if-eq v0, v3, :cond_33

    if-eq v0, v4, :cond_2a

    const/4 p3, 0x5

    if-ne v0, p3, :cond_25

    .line 73
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->readFixed32()I

    move-result p2

    invoke-virtual {p0, p1, v1, p2}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->addFixed32(Ljava/lang/Object;II)V

    return v2

    .line 101
    :cond_25
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    :cond_2a
    if-eqz p3, :cond_2e

    const/4 p0, 0x0

    return p0

    .line 97
    :cond_2e
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 82
    :cond_33
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->newBuilder()Ljava/lang/Object;

    move-result-object v0

    .line 83
    invoke-static {v1, v4}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v3

    add-int/2addr p3, v2

    .line 85
    sget v4, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->recursionLimit:I

    if-ge p3, v4, :cond_56

    .line 88
    invoke-direct {p0, v0, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->mergeFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;I)V

    .line 90
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->getTag()I

    move-result p2

    if-ne v3, p2, :cond_51

    .line 93
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, v1, p2}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->addGroup(Ljava/lang/Object;ILjava/lang/Object;)V

    return v2

    .line 91
    :cond_51
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 86
    :cond_56
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 79
    :cond_5b
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->readBytes()Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object p2

    invoke-virtual {p0, p1, v1, p2}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->addLengthDelimited(Ljava/lang/Object;ILcom/android/wifi/x/com/google/protobuf/ByteString;)V

    return v2

    .line 76
    :cond_63
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide p2

    invoke-virtual {p0, p1, v1, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->addFixed64(Ljava/lang/Object;IJ)V

    return v2

    .line 70
    :cond_6b
    invoke-interface {p2}, Lcom/android/wifi/x/com/google/protobuf/Reader;->readInt64()J

    move-result-wide p2

    invoke-virtual {p0, p1, v1, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSchema;->addVarint(Ljava/lang/Object;IJ)V

    return v2
.end method

.method abstract newBuilder()Ljava/lang/Object;
.end method

.method abstract setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
.end method

.method abstract setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
.end method

.method abstract shouldDiscardUnknownFields(Lcom/android/wifi/x/com/google/protobuf/Reader;)Z
.end method

.method abstract toImmutable(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method abstract writeAsMessageSetTo(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Writer;)V
.end method

.method abstract writeTo(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Writer;)V
.end method
