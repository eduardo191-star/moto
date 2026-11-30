.class Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;
.super Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;
.source "UnknownFieldSetLiteSchema.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;-><init>()V

    return-void
.end method


# virtual methods
.method addFixed32(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;II)V
    .registers 4

    const/4 p0, 0x5

    .line 36
    invoke-static {p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addFixed32(Ljava/lang/Object;II)V
    .registers 4

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->addFixed32(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;II)V

    return-void
.end method

.method addFixed64(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;IJ)V
    .registers 5

    const/4 p0, 0x1

    .line 41
    invoke-static {p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addFixed64(Ljava/lang/Object;IJ)V
    .registers 5

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->addFixed64(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;IJ)V

    return-void
.end method

.method addGroup(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;ILcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V
    .registers 4

    const/4 p0, 0x3

    .line 51
    invoke-static {p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addGroup(Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 4

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    check-cast p3, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->addGroup(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;ILcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method addLengthDelimited(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 4

    const/4 p0, 0x2

    .line 46
    invoke-static {p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addLengthDelimited(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 4

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->addLengthDelimited(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method addVarint(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;IJ)V
    .registers 5

    const/4 p0, 0x0

    .line 31
    invoke-static {p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addVarint(Ljava/lang/Object;IJ)V
    .registers 5

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->addVarint(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;IJ)V

    return-void
.end method

.method getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 4

    .line 72
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 75
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_11

    .line 76
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 77
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V

    :cond_11
    return-object v0
.end method

.method bridge synthetic getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method getFromMessage(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 2

    .line 67
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    iget-object p0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    return-object p0
.end method

.method bridge synthetic getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method getSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)I
    .registers 2

    .line 115
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getSerializedSize()I

    move-result p0

    return p0
.end method

.method bridge synthetic getSerializedSize(Ljava/lang/Object;)I
    .registers 2

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->getSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)I

    move-result p0

    return p0
.end method

.method getSerializedSizeAsMessageSet(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)I
    .registers 2

    .line 120
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getSerializedSizeAsMessageSet()I

    move-result p0

    return p0
.end method

.method bridge synthetic getSerializedSizeAsMessageSet(Ljava/lang/Object;)I
    .registers 2

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->getSerializedSizeAsMessageSet(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)I

    move-result p0

    return p0
.end method

.method makeImmutable(Ljava/lang/Object;)V
    .registers 2

    .line 89
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->makeImmutable()V

    return-void
.end method

.method merge(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 104
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return-object p1

    .line 107
    :cond_b
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 108
    invoke-static {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->mutableCopyOf(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0

    .line 110
    :cond_1a
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->merge(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method newBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 1

    .line 26
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic newBuilder()Ljava/lang/Object;
    .registers 1

    .line 12
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->newBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method setBuilderToMessage(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V
    .registers 3

    .line 84
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method bridge synthetic setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 12
    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->setBuilderToMessage(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method setToMessage(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V
    .registers 3

    .line 62
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    iput-object p2, p1, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method bridge synthetic setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 12
    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method shouldDiscardUnknownFields(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method toImmutable(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;
    .registers 2

    .line 56
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->makeImmutable()V

    return-object p1
.end method

.method bridge synthetic toImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->toImmutable(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method writeAsMessageSetTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 3

    .line 99
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->writeAsMessageSetTo(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method

.method bridge synthetic writeAsMessageSetTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 3

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->writeAsMessageSetTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method

.method writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 3

    .line 94
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method

.method bridge synthetic writeTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 3

    .line 12
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method
