.class abstract Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
.super Ljava/lang/Object;
.source "UnknownFieldSchema.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "B:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final blacklist DEFAULT_RECURSION_LIMIT:I = 0x64

.field private static volatile blacklist recursionLimit:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 19
    const/16 v0, 0x64

    sput v0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->recursionLimit:I

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 14
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TT;TB;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final blacklist mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)V
    .registers 6
    .param p2, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p3, "currentDepth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TT;TB;>;"
    .local p1, "unknownFields":Ljava/lang/Object;, "TB;"
    nop

    :cond_1
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->getFieldNumber()I

    move-result v0

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_11

    .line 109
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 110
    nop

    .line 113
    :cond_11
    return-void
.end method


# virtual methods
.method abstract blacklist addFixed32(Ljava/lang/Object;II)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;II)V"
        }
    .end annotation
.end method

.method abstract blacklist addFixed64(Ljava/lang/Object;IJ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;IJ)V"
        }
    .end annotation
.end method

.method abstract blacklist addGroup(Ljava/lang/Object;ILjava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;ITT;)V"
        }
    .end annotation
.end method

.method abstract blacklist addLengthDelimited(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;I",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ")V"
        }
    .end annotation
.end method

.method abstract blacklist addVarint(Ljava/lang/Object;IJ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;IJ)V"
        }
    .end annotation
.end method

.method abstract blacklist getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TB;"
        }
    .end annotation
.end method

.method abstract blacklist getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation
.end method

.method abstract blacklist getSerializedSize(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method

.method abstract blacklist getSerializedSizeAsMessageSet(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method

.method abstract blacklist makeImmutable(Ljava/lang/Object;)V
.end method

.method abstract blacklist merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)TT;"
        }
    .end annotation
.end method

.method final blacklist mergeOneFieldFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)Z
    .registers 10
    .param p2, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p3, "currentDepth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "I)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TT;TB;>;"
    .local p1, "unknownFields":Ljava/lang/Object;, "TB;"
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->getTag()I

    move-result v0

    .line 67
    .local v0, "tag":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 68
    .local v1, "fieldNumber":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v2

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_6a

    .line 101
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v2

    throw v2

    .line 73
    :pswitch_15
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32()I

    move-result v2

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addFixed32(Ljava/lang/Object;II)V

    .line 74
    return v3

    .line 96
    :pswitch_1d
    if-eqz p3, :cond_21

    .line 99
    const/4 v2, 0x0

    return v2

    .line 97
    :cond_21
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 82
    :pswitch_26
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->newBuilder()Ljava/lang/Object;

    move-result-object v2

    .line 83
    .local v2, "subFields":Ljava/lang/Object;, "TB;"
    const/4 v4, 0x4

    invoke-static {v1, v4}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v4

    .line 84
    .local v4, "endGroupTag":I
    add-int/2addr p3, v3

    .line 85
    sget v5, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->recursionLimit:I

    if-ge p3, v5, :cond_4c

    .line 88
    invoke-direct {p0, v2, p2, p3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;I)V

    .line 89
    add-int/lit8 p3, p3, -0x1

    .line 90
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->getTag()I

    move-result v5

    if-ne v4, v5, :cond_47

    .line 93
    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, p1, v1, v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addGroup(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 94
    return v3

    .line 91
    :cond_47
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 86
    :cond_4c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 79
    .end local v2    # "subFields":Ljava/lang/Object;, "TB;"
    .end local v4    # "endGroupTag":I
    :pswitch_51
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addLengthDelimited(Ljava/lang/Object;ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 80
    return v3

    .line 76
    :pswitch_59
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide v4

    invoke-virtual {p0, p1, v1, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addFixed64(Ljava/lang/Object;IJ)V

    .line 77
    return v3

    .line 70
    :pswitch_61
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64()J

    move-result-wide v4

    invoke-virtual {p0, p1, v1, v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addVarint(Ljava/lang/Object;IJ)V

    .line 71
    return v3

    nop

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_61
        :pswitch_59
        :pswitch_51
        :pswitch_26
        :pswitch_1d
        :pswitch_15
    .end packed-switch
.end method

.method abstract blacklist newBuilder()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation
.end method

.method abstract blacklist setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TB;)V"
        }
    .end annotation
.end method

.method public blacklist setRecursionLimit(I)V
    .registers 2
    .param p1, "limit"    # I

    .line 132
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TT;TB;>;"
    sput p1, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->recursionLimit:I

    .line 133
    return-void
.end method

.method abstract blacklist setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TT;)V"
        }
    .end annotation
.end method

.method abstract blacklist shouldDiscardUnknownFields(Landroid/net/http/internal/com/google/protobuf/Reader;)Z
.end method

.method abstract blacklist toImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;)TT;"
        }
    .end annotation
.end method

.method abstract blacklist writeAsMessageSetTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract blacklist writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
