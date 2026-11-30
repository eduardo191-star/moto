.class Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;
.super Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;
.source "UnknownFieldSetLiteSchema.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;-><init>()V

    return-void
.end method


# virtual methods
.method addLengthDelimited(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;ILcom/android/server/deviceconfig/internal/protobuf/ByteString;)V
    .registers 4

    const/4 p0, 0x2

    .line 46
    invoke-static {p2, p0}, Lcom/android/server/deviceconfig/internal/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addLengthDelimited(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/protobuf/ByteString;)V
    .registers 4

    .line 12
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->addLengthDelimited(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;ILcom/android/server/deviceconfig/internal/protobuf/ByteString;)V

    return-void
.end method

.method addVarint(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;IJ)V
    .registers 5

    const/4 p0, 0x0

    .line 31
    invoke-static {p2, p0}, Lcom/android/server/deviceconfig/internal/protobuf/WireFormat;->makeTag(II)I

    move-result p0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return-void
.end method

.method bridge synthetic addVarint(Ljava/lang/Object;IJ)V
    .registers 5

    .line 12
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->addVarint(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;IJ)V

    return-void
.end method

.method getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 4

    .line 72
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 75
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_11

    .line 76
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 77
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)V

    :cond_11
    return-object v0
.end method

.method bridge synthetic getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method getFromMessage(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 2

    .line 67
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    iget-object p0, p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    return-object p0
.end method

.method bridge synthetic getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 12
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method makeImmutable(Ljava/lang/Object;)V
    .registers 2

    .line 89
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->getFromMessage(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->makeImmutable()V

    return-void
.end method

.method merge(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 104
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return-object p1

    .line 107
    :cond_b
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 108
    invoke-static {p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->mutableCopyOf(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0

    .line 110
    :cond_1a
    invoke-virtual {p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->mergeFrom(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 12
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    check-cast p2, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->merge(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object p0

    return-object p0
.end method

.method setBuilderToMessage(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)V
    .registers 3

    .line 84
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method bridge synthetic setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 12
    check-cast p2, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->setBuilderToMessage(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)V

    return-void
.end method

.method setToMessage(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)V
    .registers 3

    .line 62
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    iput-object p2, p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method bridge synthetic setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 12
    check-cast p2, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLiteSchema;->setToMessage(Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)V

    return-void
.end method
