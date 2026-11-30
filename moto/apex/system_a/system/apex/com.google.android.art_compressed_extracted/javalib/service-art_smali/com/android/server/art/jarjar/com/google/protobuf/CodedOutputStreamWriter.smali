.class final Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;
.super Ljava/lang/Object;
.source "CodedOutputStreamWriter.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/Writer;


# instance fields
.field private final output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;


# direct methods
.method private constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, "output"

    invoke-static {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    .line 33
    iput-object p0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    return-void
.end method

.method public static forCodedOutput(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    if-eqz v0, :cond_5

    return-object v0

    .line 28
    :cond_5
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)V

    return-object v0
.end method

.method private writeDeterministicMap(ILcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 4

    .line 578
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    const/4 p0, 0x0

    throw p0
.end method

.method private writeLazyString(ILjava/lang/Object;)V
    .registers 4

    .line 397
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_c

    .line 398
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    return-void

    .line 400
    :cond_c
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method


# virtual methods
.method public fieldOrder()Lcom/android/server/art/jarjar/com/google/protobuf/Writer$FieldOrder;
    .registers 1

    .line 38
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/Writer$FieldOrder;->ASCENDING:Lcom/android/server/art/jarjar/com/google/protobuf/Writer$FieldOrder;

    return-object p0
.end method

.method public writeBool(IZ)V
    .registers 3

    .line 97
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    return-void
.end method

.method public writeBoolList(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 362
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 366
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 367
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 369
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 372
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 373
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeBoolNoTag(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 376
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 377
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 3

    .line 107
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method public writeBytesList(ILjava/util/List;)V
    .registers 6

    const/4 v0, 0x0

    .line 406
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 407
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public writeDouble(ID)V
    .registers 4

    .line 67
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    return-void
.end method

.method public writeDoubleList(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 314
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 318
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 319
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 321
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 324
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 325
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Double;

    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeDoubleNoTag(D)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 328
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 329
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeEndGroup(I)V
    .registers 3

    .line 155
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    return-void
.end method

.method public writeEnum(II)V
    .registers 3

    .line 72
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    return-void
.end method

.method public writeEnumList(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 338
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 342
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 343
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 345
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 348
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 349
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 352
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 353
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeFixed32(II)V
    .registers 3

    .line 92
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    return-void
.end method

.method public writeFixed32List(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 195
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 199
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 200
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 202
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 205
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 206
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 209
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 210
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeFixed64(IJ)V
    .registers 4

    .line 87
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    return-void
.end method

.method public writeFixed64List(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 266
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 270
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 271
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 273
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 276
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 277
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 280
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 281
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeFloat(IF)V
    .registers 3

    .line 62
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    return-void
.end method

.method public writeFloatList(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 290
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 294
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 295
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 297
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 300
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 301
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFloatNoTag(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 304
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 305
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeGroup(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 4

    .line 143
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeGroup(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    return-void
.end method

.method public writeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 6

    const/4 v0, 0x0

    .line 555
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 556
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeGroup(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public writeInt32(II)V
    .registers 3

    .line 82
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    return-void
.end method

.method public writeInt32List(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 171
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 175
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 176
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 178
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 181
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 182
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 185
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 186
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeInt64(IJ)V
    .registers 4

    .line 52
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    return-void
.end method

.method public writeInt64List(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 218
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 222
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 223
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 225
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 228
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 229
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 232
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 233
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeMap(ILcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 8

    .line 563
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->isSerializationDeterministic()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 564
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicMap(ILcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    return-void

    .line 567
    :cond_c
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_14
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 568
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v2, 0x2

    invoke-virtual {v1, p1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 569
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    .line 570
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    .line 569
    invoke-virtual {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 571
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, p2, v2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_14

    :cond_45
    return-void
.end method

.method public writeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 4

    .line 132
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    return-void
.end method

.method public writeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 6

    const/4 v0, 0x0

    .line 540
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 541
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public final writeMessageSetItem(ILjava/lang/Object;)V
    .registers 4

    .line 160
    instance-of v0, p2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz v0, :cond_c

    .line 161
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeRawMessageSetExtension(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void

    .line 163
    :cond_c
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeMessageSetExtension(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    return-void
.end method

.method public writeSFixed32(II)V
    .registers 3

    .line 47
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    return-void
.end method

.method public writeSFixed32List(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 439
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 443
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 444
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 446
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 449
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 450
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 453
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 454
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeSFixed64(IJ)V
    .registers 4

    .line 57
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    return-void
.end method

.method public writeSFixed64List(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 463
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 467
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 468
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 470
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 473
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 474
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 477
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 478
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeSInt32(II)V
    .registers 3

    .line 117
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    return-void
.end method

.method public writeSInt32List(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 487
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 491
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 492
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 494
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 497
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 498
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 501
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 502
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeSInt64(IJ)V
    .registers 4

    .line 122
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    return-void
.end method

.method public writeSInt64List(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 511
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 515
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 516
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 518
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 521
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 522
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 525
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 526
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeStartGroup(I)V
    .registers 3

    .line 149
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    return-void
.end method

.method public writeString(ILjava/lang/String;)V
    .registers 3

    .line 102
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    return-void
.end method

.method public writeStringList(ILjava/util/List;)V
    .registers 6

    .line 384
    instance-of v0, p2, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 385
    move-object v0, p2

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    .line 386
    :goto_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 387
    invoke-interface {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeLazyString(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 390
    :cond_18
    :goto_18
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2c

    .line 391
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, p1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_2c
    return-void
.end method

.method public writeUInt32(II)V
    .registers 3

    .line 112
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    return-void
.end method

.method public writeUInt32List(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 415
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 419
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 420
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 422
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 425
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 426
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 429
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 430
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeUInt64(IJ)V
    .registers 4

    .line 77
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    return-void
.end method

.method public writeUInt64List(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 242
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 246
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 247
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 249
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 252
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 253
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 256
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 257
    iget-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method
