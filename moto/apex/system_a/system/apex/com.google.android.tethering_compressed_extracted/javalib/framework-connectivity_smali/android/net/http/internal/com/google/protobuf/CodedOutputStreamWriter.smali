.class final Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;
.super Ljava/lang/Object;
.source "CodedOutputStreamWriter.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Writer;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation


# instance fields
.field private final blacklist output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;


# direct methods
.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 3
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, "output"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    .line 33
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    iput-object p0, v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->wrapper:Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;

    .line 34
    return-void
.end method

.method public static blacklist forCodedOutput(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;
    .registers 2
    .param p0, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    .line 25
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->wrapper:Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;

    if-eqz v0, :cond_7

    .line 26
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->wrapper:Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;

    return-object v0

    .line 28
    :cond_7
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    return-object v0
.end method

.method private blacklist writeBoolListInternal(ILandroid/net/http/internal/com/google/protobuf/BooleanArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 629
    if-eqz p3, :cond_35

    .line 630
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 633
    const/4 v0, 0x0

    .line 634
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 635
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v2

    add-int/2addr v0, v2

    .line 634
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 637
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 640
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 641
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBoolNoTag(Z)V

    .line 640
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 643
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 644
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 645
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 644
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 648
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeBoolListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 652
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    if-eqz p3, :cond_41

    .line 653
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 656
    const/4 v0, 0x0

    .line 657
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 658
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v2

    add-int/2addr v0, v2

    .line 657
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 660
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 663
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 664
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBoolNoTag(Z)V

    .line 663
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 666
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 667
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 668
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 667
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 671
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeDeterministicBooleanMapEntry(IZLjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "key"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(IZTV;",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "Ljava/lang/Boolean;",
            "TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1069
    .local p3, "value":Ljava/lang/Object;, "TV;"
    .local p4, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<Ljava/lang/Boolean;TV;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1070
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p4, v1, p3}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1071
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, p4, v1, p3}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1072
    return-void
.end method

.method private blacklist writeDeterministicIntegerMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 12
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "Ljava/lang/Integer;",
            "TV;>;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1077
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<Ljava/lang/Integer;TV;>;"
    .local p3, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;TV;>;"
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1078
    .local v0, "keys":[I
    const/4 v1, 0x0

    .line 1079
    .local v1, "index":I
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1080
    .local v3, "k":I
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "index":I
    .local v4, "index":I
    aput v3, v0, v1

    .line 1081
    .end local v3    # "k":I
    move v1, v4

    goto :goto_f

    .line 1082
    .end local v4    # "index":I
    .restart local v1    # "index":I
    :cond_25
    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    .line 1083
    array-length v2, v0

    const/4 v3, 0x0

    :goto_2a
    if-ge v3, v2, :cond_55

    aget v4, v0, v3

    .line 1084
    .local v4, "key":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1085
    .local v5, "value":Ljava/lang/Object;, "TV;"
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v7, 0x2

    invoke-virtual {v6, p1, v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1086
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p2, v7, v5}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1087
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, p2, v7, v5}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1083
    .end local v4    # "key":I
    .end local v5    # "value":Ljava/lang/Object;, "TV;"
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 1089
    :cond_55
    return-void
.end method

.method private blacklist writeDeterministicLongMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 13
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "Ljava/lang/Long;",
            "TV;>;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1094
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<Ljava/lang/Long;TV;>;"
    .local p3, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;TV;>;"
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [J

    .line 1095
    .local v0, "keys":[J
    const/4 v1, 0x0

    .line 1096
    .local v1, "index":I
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 1097
    .local v3, "k":J
    add-int/lit8 v5, v1, 0x1

    .end local v1    # "index":I
    .local v5, "index":I
    aput-wide v3, v0, v1

    .line 1098
    .end local v3    # "k":J
    move v1, v5

    goto :goto_f

    .line 1099
    .end local v5    # "index":I
    .restart local v1    # "index":I
    :cond_25
    invoke-static {v0}, Ljava/util/Arrays;->sort([J)V

    .line 1100
    array-length v2, v0

    const/4 v3, 0x0

    :goto_2a
    if-ge v3, v2, :cond_55

    aget-wide v4, v0, v3

    .line 1101
    .local v4, "key":J
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {p3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 1102
    .local v6, "value":Ljava/lang/Object;, "TV;"
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v8, 0x2

    invoke-virtual {v7, p1, v8}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1103
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {p2, v8, v6}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1104
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v7, p2, v8, v6}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1100
    .end local v4    # "key":J
    .end local v6    # "value":Ljava/lang/Object;, "TV;"
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 1106
    :cond_55
    return-void
.end method

.method private blacklist writeDeterministicMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Ljava/util/Map<",
            "TK;TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1029
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p3, "map":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    iget-object v1, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_54

    .line 1062
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "does not support key type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1058
    :pswitch_28
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicStringMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    .line 1060
    goto :goto_52

    .line 1054
    :pswitch_2c
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicLongMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    .line 1056
    goto :goto_52

    .line 1046
    :pswitch_30
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicIntegerMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    .line 1048
    goto :goto_52

    .line 1032
    :pswitch_34
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    .local v2, "value":Ljava/lang/Object;, "TV;"
    if-eqz v1, :cond_43

    .line 1033
    invoke-direct {p0, p1, v0, v2, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicBooleanMapEntry(IZLjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;)V

    .line 1036
    :cond_43
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    if-eqz v1, :cond_52

    .line 1037
    invoke-direct {p0, p1, v0, v2, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicBooleanMapEntry(IZLjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;)V

    .line 1064
    .end local v2    # "value":Ljava/lang/Object;, "TV;"
    :cond_52
    :goto_52
    return-void

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_34
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method private blacklist writeDeterministicStringMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 12
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "Ljava/lang/String;",
            "TV;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1111
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<Ljava/lang/String;TV;>;"
    .local p3, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;TV;>;"
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1112
    .local v0, "keys":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 1113
    .local v1, "index":I
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1114
    .local v3, "k":Ljava/lang/String;
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "index":I
    .local v4, "index":I
    aput-object v3, v0, v1

    .line 1115
    .end local v3    # "k":Ljava/lang/String;
    move v1, v4

    goto :goto_f

    .line 1116
    .end local v4    # "index":I
    .restart local v1    # "index":I
    :cond_21
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 1117
    array-length v2, v0

    const/4 v3, 0x0

    :goto_26
    if-ge v3, v2, :cond_45

    aget-object v4, v0, v3

    .line 1118
    .local v4, "key":Ljava/lang/String;
    invoke-interface {p3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1119
    .local v5, "value":Ljava/lang/Object;, "TV;"
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v7, 0x2

    invoke-virtual {v6, p1, v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1120
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {p2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1121
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-static {v6, p2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1117
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/Object;, "TV;"
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 1123
    :cond_45
    return-void
.end method

.method private blacklist writeDoubleListInternal(ILandroid/net/http/internal/com/google/protobuf/DoubleArrayList;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 517
    if-eqz p3, :cond_35

    .line 518
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 521
    const/4 v0, 0x0

    .line 522
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 523
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v2

    add-int/2addr v0, v2

    .line 522
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 525
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 528
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 529
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeDoubleNoTag(D)V

    .line 528
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 531
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 532
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 533
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    .line 532
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 536
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeDoubleListInternal(ILjava/util/List;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 540
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    if-eqz p3, :cond_41

    .line 541
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 544
    const/4 v0, 0x0

    .line 545
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 546
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v2

    add-int/2addr v0, v2

    .line 545
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 548
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 551
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 552
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeDoubleNoTag(D)V

    .line 551
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 554
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 555
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 556
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    .line 555
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 559
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeEnumListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 573
    if-eqz p3, :cond_35

    .line 574
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 577
    const/4 v0, 0x0

    .line 578
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 579
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 578
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 581
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 584
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 585
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    .line 584
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 587
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 588
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 589
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 588
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 592
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeEnumListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 596
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_41

    .line 597
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 600
    const/4 v0, 0x0

    .line 601
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 602
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 601
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 604
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 607
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 608
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    .line 607
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 610
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 611
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 612
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 611
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 615
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeFixed32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    if-eqz p3, :cond_35

    .line 240
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 243
    const/4 v0, 0x0

    .line 244
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 245
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 244
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 247
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 250
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 251
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 250
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 253
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 254
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 255
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 254
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 258
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeFixed32ListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_41

    .line 263
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 266
    const/4 v0, 0x0

    .line 267
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 268
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 267
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 270
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 273
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 274
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 273
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 276
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 277
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 278
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 277
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 281
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeFixed64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 405
    if-eqz p3, :cond_35

    .line 406
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 409
    const/4 v0, 0x0

    .line 410
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 411
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 410
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 413
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 416
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 417
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 416
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 419
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 420
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 421
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 420
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 424
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeFixed64ListInternal(ILjava/util/List;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_41

    .line 429
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 432
    const/4 v0, 0x0

    .line 433
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 434
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 433
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 436
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 439
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 440
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 439
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 442
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 443
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 444
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 443
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 447
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeFloatListInternal(ILandroid/net/http/internal/com/google/protobuf/FloatArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 461
    if-eqz p3, :cond_35

    .line 462
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 465
    const/4 v0, 0x0

    .line 466
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 467
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v2

    add-int/2addr v0, v2

    .line 466
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 469
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 472
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 473
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFloatNoTag(F)V

    .line 472
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 475
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 476
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 477
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    .line 476
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 480
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeFloatListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 484
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    if-eqz p3, :cond_41

    .line 485
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 488
    const/4 v0, 0x0

    .line 489
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 490
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v2

    add-int/2addr v0, v2

    .line 489
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 492
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 495
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 496
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFloatNoTag(F)V

    .line 495
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 498
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 499
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 500
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    .line 499
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 503
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeInt32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    if-eqz p3, :cond_35

    .line 184
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 187
    const/4 v0, 0x0

    .line 188
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 189
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 188
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 191
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 194
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 195
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 194
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 197
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 198
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 199
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 198
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 202
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeInt32ListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_41

    .line 207
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 210
    const/4 v0, 0x0

    .line 211
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 212
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 211
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 214
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 217
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 218
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 217
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 220
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 221
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 222
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 221
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 225
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeInt64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 294
    if-eqz p3, :cond_35

    .line 295
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 298
    const/4 v0, 0x0

    .line 299
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 300
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 299
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 302
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 305
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 306
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt64NoTag(J)V

    .line 305
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 308
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 309
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 310
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    .line 309
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 313
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeInt64ListInternal(ILjava/util/List;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_41

    .line 318
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 321
    const/4 v0, 0x0

    .line 322
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 323
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 322
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 325
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 328
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 329
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt64NoTag(J)V

    .line 328
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 331
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 332
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 333
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    .line 332
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 336
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeLazyString(ILjava/lang/Object;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 688
    instance-of v0, p2, Ljava/lang/String;

    .line 691
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    .line 688
    if-eqz v0, :cond_d

    .line 689
    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    goto :goto_13

    .line 691
    :cond_d
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 693
    :goto_13
    return-void
.end method

.method private blacklist writeSFixed32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 770
    if-eqz p3, :cond_35

    .line 771
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 774
    const/4 v0, 0x0

    .line 775
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 776
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 775
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 778
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 781
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 782
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed32NoTag(I)V

    .line 781
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 784
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 785
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 786
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    .line 785
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 789
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeSFixed32ListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 793
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_41

    .line 794
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 797
    const/4 v0, 0x0

    .line 798
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 799
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 798
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 801
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 804
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 805
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed32NoTag(I)V

    .line 804
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 807
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 808
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 809
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    .line 808
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 812
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeSFixed64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 826
    if-eqz p3, :cond_35

    .line 827
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 830
    const/4 v0, 0x0

    .line 831
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 832
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 831
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 834
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 837
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 838
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed64NoTag(J)V

    .line 837
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 840
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 841
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 842
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    .line 841
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 845
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeSFixed64ListInternal(ILjava/util/List;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 849
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_41

    .line 850
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 853
    const/4 v0, 0x0

    .line 854
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 855
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 854
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 857
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 860
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 861
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed64NoTag(J)V

    .line 860
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 863
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 864
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 865
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    .line 864
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 868
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeSInt32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 882
    if-eqz p3, :cond_35

    .line 883
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 886
    const/4 v0, 0x0

    .line 887
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 888
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 887
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 890
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 893
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 894
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt32NoTag(I)V

    .line 893
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 896
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 897
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 898
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    .line 897
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 901
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeSInt64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 938
    if-eqz p3, :cond_35

    .line 939
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 942
    const/4 v0, 0x0

    .line 943
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 944
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 943
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 946
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 949
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 950
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt64NoTag(J)V

    .line 949
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 952
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 953
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 954
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    .line 953
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 957
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeSInt64ListInternal(ILjava/util/List;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 961
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_41

    .line 962
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 965
    const/4 v0, 0x0

    .line 966
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 967
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 966
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 969
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 972
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 973
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt64NoTag(J)V

    .line 972
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 975
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 976
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 977
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    .line 976
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 980
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method private blacklist writeUInt32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 714
    if-eqz p3, :cond_35

    .line 715
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 718
    const/4 v0, 0x0

    .line 719
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 720
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 719
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 722
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 725
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 726
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 725
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 728
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 729
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 730
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 729
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 733
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeUInt64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 349
    if-eqz p3, :cond_35

    .line 350
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 353
    const/4 v0, 0x0

    .line 354
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 355
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 354
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 357
    .end local v1    # "i":I
    :cond_1c
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 360
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_22
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 361
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 360
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 363
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_34
    goto :goto_48

    .line 364
    :cond_35
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 365
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 364
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 368
    .end local v0    # "i":I
    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist writeUInt64ListInternal(ILjava/util/List;Z)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 372
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_41

    .line 373
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 376
    const/4 v0, 0x0

    .line 377
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 378
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v2

    add-int/2addr v0, v2

    .line 377
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 380
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 383
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 384
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 383
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 386
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 387
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 388
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 387
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 391
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method


# virtual methods
.method public blacklist fieldOrder()Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;
    .registers 2

    .line 38
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;->ASCENDING:Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    return-object v0
.end method

.method public blacklist getTotalBytesWritten()I
    .registers 2

    .line 42
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->getTotalBytesWritten()I

    move-result v0

    return v0
.end method

.method public blacklist writeBool(IZ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 98
    return-void
.end method

.method public blacklist writeBoolList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 620
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    if-eqz v0, :cond_b

    .line 621
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeBoolListInternal(ILandroid/net/http/internal/com/google/protobuf/BooleanArrayList;Z)V

    goto :goto_e

    .line 623
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeBoolListInternal(ILjava/util/List;Z)V

    .line 625
    :goto_e
    return-void
.end method

.method public blacklist writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 108
    return-void
.end method

.method public blacklist writeBytesList(ILjava/util/List;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 697
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 698
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 697
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 700
    .end local v0    # "i":I
    :cond_15
    return-void
.end method

.method public blacklist writeDouble(ID)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    .line 68
    return-void
.end method

.method public blacklist writeDoubleList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 508
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    if-eqz v0, :cond_b

    .line 509
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDoubleListInternal(ILandroid/net/http/internal/com/google/protobuf/DoubleArrayList;Z)V

    goto :goto_e

    .line 511
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDoubleListInternal(ILjava/util/List;Z)V

    .line 513
    :goto_e
    return-void
.end method

.method public blacklist writeEndGroup(I)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 159
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 160
    return-void
.end method

.method public blacklist writeEnum(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 73
    return-void
.end method

.method public blacklist writeEnumList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 564
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 565
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeEnumListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 567
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeEnumListInternal(ILjava/util/List;Z)V

    .line 569
    :goto_e
    return-void
.end method

.method public blacklist writeFixed32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    .line 93
    return-void
.end method

.method public blacklist writeFixed32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 231
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeFixed32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 233
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeFixed32ListInternal(ILjava/util/List;Z)V

    .line 235
    :goto_e
    return-void
.end method

.method public blacklist writeFixed64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    .line 88
    return-void
.end method

.method public blacklist writeFixed64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 397
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeFixed64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 399
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeFixed64ListInternal(ILjava/util/List;Z)V

    .line 401
    :goto_e
    return-void
.end method

.method public blacklist writeFloat(IF)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    .line 63
    return-void
.end method

.method public blacklist writeFloatList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    if-eqz v0, :cond_b

    .line 453
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeFloatListInternal(ILandroid/net/http/internal/com/google/protobuf/FloatArrayList;Z)V

    goto :goto_e

    .line 455
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeFloatListInternal(ILjava/util/List;Z)V

    .line 457
    :goto_e
    return-void
.end method

.method public blacklist writeGroup(ILjava/lang/Object;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 142
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-object v1, p2

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 143
    return-void
.end method

.method public blacklist writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-object v1, p2

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {v0, p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 148
    return-void
.end method

.method public blacklist writeGroupList(ILjava/util/List;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 999
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 1000
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeGroup(ILjava/lang/Object;)V

    .line 999
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1002
    .end local v0    # "i":I
    :cond_11
    return-void
.end method

.method public blacklist writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1006
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 1007
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 1006
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1009
    .end local v0    # "i":I
    :cond_11
    return-void
.end method

.method public blacklist writeInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 83
    return-void
.end method

.method public blacklist writeInt32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 175
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeInt32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 177
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeInt32ListInternal(ILjava/util/List;Z)V

    .line 179
    :goto_e
    return-void
.end method

.method public blacklist writeInt64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    .line 53
    return-void
.end method

.method public blacklist writeInt64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 285
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 286
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeInt64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 288
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeInt64ListInternal(ILjava/util/List;Z)V

    .line 290
    :goto_e
    return-void
.end method

.method public blacklist writeMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 9
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Ljava/util/Map<",
            "TK;TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1014
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p3, "map":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->isSerializationDeterministic()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1015
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    .line 1016
    return-void

    .line 1018
    :cond_c
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1019
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v3, 0x2

    invoke-virtual {v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1020
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    .line 1021
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 1020
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1022
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, p2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1023
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    goto :goto_14

    .line 1024
    :cond_45
    return-void
.end method

.method public blacklist writeMessage(ILjava/lang/Object;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-object v1, p2

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 128
    return-void
.end method

.method public blacklist writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;

    .line 134
    .local v0, "message":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<**>;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v2, 0x2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 135
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p3}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 136
    invoke-interface {p3, v0, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 137
    return-void
.end method

.method public blacklist writeMessageList(ILjava/util/List;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 984
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 985
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;)V

    .line 984
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 987
    .end local v0    # "i":I
    :cond_11
    return-void
.end method

.method public blacklist writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 991
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 992
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 991
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 994
    .end local v0    # "i":I
    :cond_11
    return-void
.end method

.method public final blacklist writeMessageSetItem(ILjava/lang/Object;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 167
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    .line 164
    if-eqz v0, :cond_d

    .line 165
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeRawMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto :goto_13

    .line 167
    :cond_d
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {v1, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 169
    :goto_13
    return-void
.end method

.method public blacklist writeSFixed32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    .line 48
    return-void
.end method

.method public blacklist writeSFixed32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 761
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 762
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 764
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed32ListInternal(ILjava/util/List;Z)V

    .line 766
    :goto_e
    return-void
.end method

.method public blacklist writeSFixed64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    .line 58
    return-void
.end method

.method public blacklist writeSFixed64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 817
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 818
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 820
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed64ListInternal(ILjava/util/List;Z)V

    .line 822
    :goto_e
    return-void
.end method

.method public blacklist writeSInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    .line 118
    return-void
.end method

.method public blacklist writeSInt32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 873
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 874
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSInt32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 876
    :cond_b
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSInt32ListInternal(ILjava/util/List;Z)V

    .line 878
    :goto_e
    return-void
.end method

.method public blacklist writeSInt32ListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 905
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_41

    .line 906
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 909
    const/4 v0, 0x0

    .line 910
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 911
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 910
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 913
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 916
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 917
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt32NoTag(I)V

    .line 916
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 919
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 920
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 921
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    .line 920
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 924
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method public blacklist writeSInt64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    .line 123
    return-void
.end method

.method public blacklist writeSInt64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 929
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 930
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSInt64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 932
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeSInt64ListInternal(ILjava/util/List;Z)V

    .line 934
    :goto_e
    return-void
.end method

.method public blacklist writeStartGroup(I)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 153
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 154
    return-void
.end method

.method public blacklist writeString(ILjava/lang/String;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 103
    return-void
.end method

.method public blacklist writeStringList(ILjava/util/List;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 675
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    if-eqz v0, :cond_19

    .line 676
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 677
    .local v0, "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_18

    .line 678
    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeLazyString(ILjava/lang/Object;)V

    .line 677
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 680
    .end local v0    # "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .end local v1    # "i":I
    :cond_18
    goto :goto_2e

    .line 681
    :cond_19
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    .line 682
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 681
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 685
    .end local v0    # "i":I
    :cond_2e
    :goto_2e
    return-void
.end method

.method public blacklist writeUInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 113
    return-void
.end method

.method public blacklist writeUInt32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 705
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 706
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeUInt32ListInternal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 708
    :cond_b
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeUInt32ListInternal(ILjava/util/List;Z)V

    .line 710
    :goto_e
    return-void
.end method

.method public blacklist writeUInt32ListInternal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 737
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_41

    .line 738
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 741
    const/4 v0, 0x0

    .line 742
    .local v0, "dataSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 743
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 742
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 745
    .end local v1    # "i":I
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 748
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 749
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 748
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 751
    .end local v0    # "dataSize":I
    .end local v1    # "i":I
    :cond_40
    goto :goto_5a

    .line 752
    :cond_41
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_42
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 753
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 752
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 756
    .end local v0    # "i":I
    :cond_5a
    :goto_5a
    return-void
.end method

.method public blacklist writeUInt64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->output:Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    .line 78
    return-void
.end method

.method public blacklist writeUInt64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    .local p2, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 341
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeUInt64ListInternal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 343
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->writeUInt64ListInternal(ILjava/util/List;Z)V

    .line 345
    :goto_e
    return-void
.end method
