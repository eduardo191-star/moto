.class Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;
.super Landroid/net/connectivity/com/google/protobuf/UnknownFieldSchema;
.source "UnknownFieldSetLiteSchema.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSchema;-><init>()V

    return-void
.end method


# virtual methods
.method addLengthDelimited(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;ILandroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 4

    const/4 p0, 0x2

    .line 46
    invoke-static {p2, p0}, Landroid/net/connectivity/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addLengthDelimited(Ljava/lang/Object;ILandroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 4

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->addLengthDelimited(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;ILandroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-void
.end method

.method addVarint(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;IJ)V
    .registers 5

    const/4 p0, 0x0

    .line 31
    invoke-static {p2, p0}, Landroid/net/connectivity/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addVarint(Ljava/lang/Object;IJ)V
    .registers 5

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->addVarint(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;IJ)V

    return-void
.end method

.method getBuilderFromMessage(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;
    .registers 4

    .line 72
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 75
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_11

    .line 76
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->newInstance()Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 77
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)V

    :cond_11
    return-object v0
.end method

.method bridge synthetic getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->getBuilderFromMessage(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method getFromMessage(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;
    .registers 2

    .line 67
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    iget-object p0, p1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    return-object p0
.end method

.method bridge synthetic getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method getSerializedSize(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)I
    .registers 2

    .line 115
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->getSerializedSize()I

    move-result p0

    return p0
.end method

.method bridge synthetic getSerializedSize(Ljava/lang/Object;)I
    .registers 2

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->getSerializedSize(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)I

    move-result p0

    return p0
.end method

.method getSerializedSizeAsMessageSet(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)I
    .registers 2

    .line 120
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->getSerializedSizeAsMessageSet()I

    move-result p0

    return p0
.end method

.method bridge synthetic getSerializedSizeAsMessageSet(Ljava/lang/Object;)I
    .registers 2

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->getSerializedSizeAsMessageSet(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)I

    move-result p0

    return p0
.end method

.method makeImmutable(Ljava/lang/Object;)V
    .registers 2

    .line 89
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->makeImmutable()V

    return-void
.end method

.method merge(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 104
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return-object p1

    .line 107
    :cond_b
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 108
    invoke-static {p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->mutableCopyOf(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0

    .line 110
    :cond_1a
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->mergeFrom(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    check-cast p2, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->merge(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method setBuilderToMessage(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)V
    .registers 3

    .line 84
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method bridge synthetic setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 12
    check-cast p2, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->setBuilderToMessage(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method setToMessage(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)V
    .registers 3

    .line 62
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    iput-object p2, p1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method bridge synthetic setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 12
    check-cast p2, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method writeAsMessageSetTo(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/Writer;)V
    .registers 3

    .line 99
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->writeAsMessageSetTo(Landroid/net/connectivity/com/google/protobuf/Writer;)V

    return-void
.end method

.method bridge synthetic writeAsMessageSetTo(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/Writer;)V
    .registers 3

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->writeAsMessageSetTo(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/Writer;)V

    return-void
.end method

.method writeTo(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/Writer;)V
    .registers 3

    .line 94
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->writeTo(Landroid/net/connectivity/com/google/protobuf/Writer;)V

    return-void
.end method

.method bridge synthetic writeTo(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/Writer;)V
    .registers 3

    .line 12
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLiteSchema;->writeTo(Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;Landroid/net/connectivity/com/google/protobuf/Writer;)V

    return-void
.end method
