.class final Landroid/net/http/internal/com/google/protobuf/FieldSet;
.super Ljava/lang/Object;
.source "FieldSet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;,
        Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
        "TT;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<",
            "TT;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist hasLazyField:Z

.field private blacklist isImmutable:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetfields(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgethasLazyField(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputhasLazyField(Landroid/net/http/internal/com/google/protobuf/FieldSet;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smcloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smcloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisInitialized(Ljava/util/Map$Entry;)Z
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isInitialized(Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisValidType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Z
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isValidType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 89
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;-><init>(Z)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 57
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->newFieldMap()Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 59
    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<",
            "TT;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 68
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "fields":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 70
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->makeImmutable()V

    .line 71
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;Landroid/net/http/internal/com/google/protobuf/FieldSet-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;-><init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V

    return-void
.end method

.method private constructor blacklist <init>(Z)V
    .registers 3
    .param p1, "dummy"    # Z

    .line 64
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->newFieldMap()Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;-><init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V

    .line 65
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->makeImmutable()V

    .line 66
    return-void
.end method

.method private static blacklist cloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;
    .registers 7
    .param p1, "copyList"    # Z
    .param p2, "resolveLazyFields"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(",
            "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<",
            "TT;",
            "Ljava/lang/Object;",
            ">;ZZ)",
            "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<",
            "TT;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 195
    .local p0, "fields":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->newFieldMap()Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    .line 196
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v1

    .line 197
    .local v1, "n":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    if-ge v2, v1, :cond_15

    .line 198
    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v3

    invoke-static {v0, v3, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneFieldEntry(Ljava/util/Map;Ljava/util/Map$Entry;ZZ)V

    .line 197
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 200
    .end local v2    # "i":I
    :cond_15
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 201
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-static {v0, v3, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneFieldEntry(Ljava/util/Map;Ljava/util/Map$Entry;ZZ)V

    .line 202
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_1d

    .line 203
    :cond_2d
    return-object v0
.end method

.method private static blacklist cloneFieldEntry(Ljava/util/Map;Ljava/util/Map$Entry;ZZ)V
    .registers 8
    .param p2, "copyList"    # Z
    .param p3, "resolveLazyFields"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(",
            "Ljava/util/Map<",
            "TT;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;ZZ)V"
        }
    .end annotation

    .line 208
    .local p0, "map":Ljava/util/Map;, "Ljava/util/Map<TT;Ljava/lang/Object;>;"
    .local p1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    .line 209
    .local v0, "key":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 210
    .local v1, "value":Ljava/lang/Object;
    if-eqz p3, :cond_1b

    instance-of v2, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v2, :cond_1b

    .line 211
    move-object v2, v1

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/LazyField;->getValue()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v2

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    .line 212
    :cond_1b
    if-eqz p2, :cond_2d

    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_2d

    .line 213
    new-instance v2, Ljava/util/ArrayList;

    move-object v3, v1

    check-cast v3, Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    .line 215
    :cond_2d
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    :goto_30
    return-void
.end method

.method private static blacklist cloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p0, "value"    # Ljava/lang/Object;

    .line 524
    instance-of v0, p0, [B

    if-eqz v0, :cond_10

    .line 525
    move-object v0, p0

    check-cast v0, [B

    .line 526
    .local v0, "bytes":[B
    array-length v1, v0

    new-array v1, v1, [B

    .line 527
    .local v1, "copy":[B
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 528
    return-object v1

    .line 530
    .end local v0    # "bytes":[B
    .end local v1    # "copy":[B
    :cond_10
    return-object p0
.end method

.method static blacklist computeElementSize(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)I
    .registers 5
    .param p0, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p1, "number"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 857
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    .line 858
    .local v0, "tagSize":I
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->GROUP:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    if-ne p0, v1, :cond_a

    .line 861
    mul-int/lit8 v0, v0, 0x2

    .line 863
    :cond_a
    invoke-static {p0, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSizeNoTag(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method static blacklist computeElementSizeNoTag(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)I
    .registers 4
    .param p0, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p1, "value"    # Ljava/lang/Object;

    .line 875
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_110

    .line 932
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "There is no way to get here, but the compiler thinks otherwise."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 925
    :pswitch_13
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    if-eqz v0, :cond_23

    .line 926
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;->getNumber()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v0

    return v0

    .line 928
    :cond_23
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v0

    return v0

    .line 915
    :pswitch_2f
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v0

    return v0

    .line 913
    :pswitch_3b
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v0

    return v0

    .line 911
    :pswitch_47
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v0

    return v0

    .line 909
    :pswitch_53
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v0

    return v0

    .line 907
    :pswitch_5f
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    return v0

    .line 895
    :pswitch_6b
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_77

    .line 896
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v0

    return v0

    .line 898
    :cond_77
    move-object v0, p1

    check-cast v0, [B

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeByteArraySizeNoTag([B)I

    move-result v0

    return v0

    .line 901
    :pswitch_7f
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_8b

    .line 902
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v0

    return v0

    .line 904
    :cond_8b
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 918
    :pswitch_93
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v0, :cond_9f

    .line 919
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldSizeNoTag(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v0

    return v0

    .line 921
    :cond_9f
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)I

    move-result v0

    return v0

    .line 893
    :pswitch_a7
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    return v0

    .line 891
    :pswitch_af
    move-object v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v0

    return v0

    .line 889
    :pswitch_bb
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v0

    return v0

    .line 887
    :pswitch_c7
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v0

    return v0

    .line 885
    :pswitch_d3
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v0

    return v0

    .line 883
    :pswitch_df
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v0

    return v0

    .line 881
    :pswitch_eb
    move-object v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v0

    return v0

    .line 879
    :pswitch_f7
    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v0

    return v0

    .line 877
    :pswitch_103
    move-object v0, p1

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v0

    return v0

    nop

    :pswitch_data_110
    .packed-switch 0x1
        :pswitch_103
        :pswitch_f7
        :pswitch_eb
        :pswitch_df
        :pswitch_d3
        :pswitch_c7
        :pswitch_bb
        :pswitch_af
        :pswitch_a7
        :pswitch_93
        :pswitch_7f
        :pswitch_6b
        :pswitch_5f
        :pswitch_53
        :pswitch_47
        :pswitch_3b
        :pswitch_2f
        :pswitch_13
    .end packed-switch
.end method

.method public static blacklist computeFieldSize(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)I
    .registers 10
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "*>;",
            "Ljava/lang/Object;",
            ")I"
        }
    .end annotation

    .line 939
    .local p0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<*>;"
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    .line 940
    .local v0, "type":Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v1

    .line 941
    .local v1, "number":I
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v2

    if-eqz v2, :cond_50

    .line 942
    move-object v2, p1

    check-cast v2, Ljava/util/List;

    .line 943
    .local v2, "valueList":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 944
    .local v3, "valueListSize":I
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isPacked()Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 945
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_23

    .line 946
    const/4 v4, 0x0

    return v4

    .line 948
    :cond_23
    const/4 v4, 0x0

    .line 949
    .local v4, "dataSize":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_25
    if-ge v5, v3, :cond_33

    .line 950
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 951
    .local v6, "element":Ljava/lang/Object;
    invoke-static {v0, v6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSizeNoTag(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)I

    move-result v7

    add-int/2addr v4, v7

    .line 949
    .end local v6    # "element":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    .line 953
    .end local v5    # "i":I
    :cond_33
    nop

    .line 954
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v5

    add-int/2addr v5, v4

    .line 955
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v6

    add-int/2addr v5, v6

    .line 953
    return v5

    .line 957
    .end local v4    # "dataSize":I
    :cond_3f
    const/4 v4, 0x0

    .line 958
    .local v4, "size":I
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_41
    if-ge v5, v3, :cond_4f

    .line 959
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 960
    .restart local v6    # "element":Ljava/lang/Object;
    invoke-static {v0, v1, v6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSize(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)I

    move-result v7

    add-int/2addr v4, v7

    .line 958
    .end local v6    # "element":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_41

    .line 962
    .end local v5    # "i":I
    :cond_4f
    return v4

    .line 965
    .end local v2    # "valueList":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v3    # "valueListSize":I
    .end local v4    # "size":I
    :cond_50
    invoke-static {v0, v1, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSize(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)I

    move-result v2

    return v2
.end method

.method public static blacklist emptySet()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;"
        }
    .end annotation

    .line 81
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    return-object v0
.end method

.method private blacklist getMessageSetSerializedSize(Ljava/util/Map$Entry;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    .line 829
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    .line 830
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 831
    .local v1, "value":Ljava/lang/Object;
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v2

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v2, v3, :cond_48

    .line 832
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v2

    if-nez v2, :cond_48

    .line 833
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isPacked()Z

    move-result v2

    if-nez v2, :cond_48

    .line 834
    instance-of v2, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v2, :cond_35

    .line 835
    nop

    .line 836
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v2

    move-object v3, v1

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/LazyField;

    .line 835
    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldMessageSetExtensionSize(ILandroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v2

    return v2

    .line 838
    :cond_35
    nop

    .line 839
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v2

    move-object v3, v1

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 838
    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeMessageSetExtensionSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)I

    move-result v2

    return v2

    .line 842
    :cond_48
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeFieldSize(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)I

    move-result v2

    return v2
.end method

.method static blacklist getWireFormatForFieldType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)I
    .registers 3
    .param p0, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p1, "isPacked"    # Z

    .line 505
    if-eqz p1, :cond_4

    .line 506
    const/4 v0, 0x2

    return v0

    .line 508
    :cond_4
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v0

    return v0
.end method

.method private static blacklist isInitialized(Ljava/util/Map$Entry;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 468
    .local p0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    .line 469
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v1

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v1, v2, :cond_3a

    .line 470
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 471
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 472
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 473
    .local v2, "listSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1f
    if-ge v3, v2, :cond_30

    .line 474
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 475
    .local v4, "element":Ljava/lang/Object;
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isMessageFieldValueInitialized(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2d

    .line 476
    const/4 v5, 0x0

    return v5

    .line 473
    .end local v4    # "element":Ljava/lang/Object;
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 479
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v2    # "listSize":I
    .end local v3    # "i":I
    :cond_30
    goto :goto_3a

    .line 480
    :cond_31
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isMessageFieldValueInitialized(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 483
    :cond_3a
    :goto_3a
    const/4 v1, 0x1

    return v1
.end method

.method private static blacklist isMessageFieldValueInitialized(Ljava/lang/Object;)Z
    .registers 3
    .param p0, "value"    # Ljava/lang/Object;

    .line 487
    instance-of v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageLiteOrBuilder;

    if-eqz v0, :cond_c

    .line 490
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLiteOrBuilder;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLiteOrBuilder;->isInitialized()Z

    move-result v0

    return v0

    .line 491
    :cond_c
    instance-of v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v0, :cond_12

    .line 492
    const/4 v0, 0x1

    return v0

    .line 494
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Wrong object type used with protocol message reflection."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist isValidType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Z
    .registers 5
    .param p0, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p1, "value"    # Ljava/lang/Object;

    .line 417
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$1;->$SwitchMap$com$google$protobuf$WireFormat$JavaType:[I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_48

    .line 438
    return v2

    .line 436
    :pswitch_15
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-nez v0, :cond_1f

    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v0, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v2

    :cond_1f
    :goto_1f
    return v1

    .line 434
    :pswitch_20
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_2a

    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    if-eqz v0, :cond_29

    goto :goto_2a

    :cond_29
    move v1, v2

    :cond_2a
    :goto_2a
    return v1

    .line 432
    :pswitch_2b
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-nez v0, :cond_35

    instance-of v0, p1, [B

    if-eqz v0, :cond_34

    goto :goto_35

    :cond_34
    move v1, v2

    :cond_35
    :goto_35
    return v1

    .line 430
    :pswitch_36
    instance-of v0, p1, Ljava/lang/String;

    return v0

    .line 428
    :pswitch_39
    instance-of v0, p1, Ljava/lang/Boolean;

    return v0

    .line 426
    :pswitch_3c
    instance-of v0, p1, Ljava/lang/Double;

    return v0

    .line 424
    :pswitch_3f
    instance-of v0, p1, Ljava/lang/Float;

    return v0

    .line 422
    :pswitch_42
    instance-of v0, p1, Ljava/lang/Long;

    return v0

    .line 420
    :pswitch_45
    instance-of v0, p1, Ljava/lang/Integer;

    return v0

    :pswitch_data_48
    .packed-switch 0x1
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_2b
        :pswitch_20
        :pswitch_15
    .end packed-switch
.end method

.method private blacklist mergeFromField(Ljava/util/Map$Entry;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 537
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    .line 538
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 539
    .local v1, "otherValue":Ljava/lang/Object;
    instance-of v2, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    .line 541
    .local v2, "isLazyField":Z
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 542
    if-nez v2, :cond_41

    .line 545
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v3

    .line 546
    .local v3, "value":Ljava/lang/Object;
    move-object v4, v1

    check-cast v4, Ljava/util/List;

    .line 547
    .local v4, "otherList":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 548
    .local v5, "otherListSize":I
    if-nez v3, :cond_27

    .line 549
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v6

    .line 551
    :cond_27
    move-object v6, v3

    check-cast v6, Ljava/util/List;

    .line 553
    .local v6, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2b
    if-ge v7, v5, :cond_3b

    .line 554
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    .line 555
    .local v8, "element":Ljava/lang/Object;
    invoke-static {v8}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    .end local v8    # "element":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    goto :goto_2b

    .line 557
    .end local v7    # "i":I
    :cond_3b
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v7, v0, v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 558
    .end local v3    # "value":Ljava/lang/Object;
    .end local v4    # "otherList":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v5    # "otherListSize":I
    .end local v6    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    goto :goto_94

    .line 543
    :cond_41
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Lazy fields can not be repeated"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 558
    :cond_49
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v3

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v3, v4, :cond_89

    .line 559
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v3

    .line 560
    .restart local v3    # "value":Ljava/lang/Object;
    if-nez v3, :cond_66

    .line 562
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 563
    if-eqz v2, :cond_88

    .line 564
    const/4 v4, 0x1

    iput-boolean v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    goto :goto_88

    .line 568
    :cond_66
    instance-of v4, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v4, :cond_71

    .line 570
    move-object v4, v1

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/LazyField;->getValue()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    .line 572
    :cond_71
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 574
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v4

    move-object v5, v1

    check-cast v5, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->internalMergeFrom(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v4

    .line 575
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    .line 576
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v4, v0, v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 578
    .end local v3    # "value":Ljava/lang/Object;
    :cond_88
    :goto_88
    goto :goto_94

    .line 579
    :cond_89
    if-nez v2, :cond_95

    .line 582
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 584
    :goto_94
    return-void

    .line 580
    :cond_95
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Lazy fields must be message-valued"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<",
            "TT;>;"
        }
    .end annotation

    .line 86
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/FieldSet-IA;)V

    return-object v0
.end method

.method public static blacklist newFieldSet()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;"
        }
    .end annotation

    .line 75
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;-><init>()V

    return-object v0
.end method

.method public static blacklist readPrimitiveField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)Ljava/lang/Object;
    .registers 4
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p2, "checkUtf8"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 599
    if-eqz p2, :cond_9

    .line 600
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$Utf8Validation;->STRICT:Landroid/net/http/internal/com/google/protobuf/WireFormat$Utf8Validation;

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->readPrimitiveField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Landroid/net/http/internal/com/google/protobuf/WireFormat$Utf8Validation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 602
    :cond_9
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$Utf8Validation;->LOOSE:Landroid/net/http/internal/com/google/protobuf/WireFormat$Utf8Validation;

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->readPrimitiveField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Landroid/net/http/internal/com/google/protobuf/WireFormat$Utf8Validation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private blacklist verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V
    .registers 7
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 404
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isValidType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 413
    return-void

    .line 405
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 409
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 410
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v2

    .line 411
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 406
    const-string v2, "Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist writeElement(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V
    .registers 5
    .param p0, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .param p1, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p2, "number"    # I
    .param p3, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 664
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->GROUP:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    if-ne p1, v0, :cond_b

    .line 665
    move-object v0, p3

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {p0, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    goto :goto_16

    .line 667
    :cond_b
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getWireFormatForFieldType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)I

    move-result v0

    invoke-virtual {p0, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 668
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElementNoTag(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    .line 670
    :goto_16
    return-void
.end method

.method static blacklist writeElementNoTag(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V
    .registers 5
    .param p0, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .param p1, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 683
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_f4

    goto/16 :goto_f2

    .line 745
    :pswitch_d
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    if-eqz v0, :cond_1d

    .line 746
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;->getNumber()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    goto/16 :goto_f2

    .line 748
    :cond_1d
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    goto/16 :goto_f2

    .line 741
    :pswitch_29
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt64NoTag(J)V

    .line 742
    goto/16 :goto_f2

    .line 738
    :pswitch_35
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSInt32NoTag(I)V

    .line 739
    goto/16 :goto_f2

    .line 735
    :pswitch_41
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed64NoTag(J)V

    .line 736
    goto/16 :goto_f2

    .line 732
    :pswitch_4d
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeSFixed32NoTag(I)V

    .line 733
    goto/16 :goto_f2

    .line 729
    :pswitch_59
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 730
    goto/16 :goto_f2

    .line 722
    :pswitch_65
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_71

    .line 723
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto/16 :goto_f2

    .line 725
    :cond_71
    move-object v0, p2

    check-cast v0, [B

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeByteArrayNoTag([B)V

    .line 727
    goto/16 :goto_f2

    .line 715
    :pswitch_79
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_85

    .line 716
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto/16 :goto_f2

    .line 718
    :cond_85
    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeStringNoTag(Ljava/lang/String;)V

    .line 720
    goto :goto_f2

    .line 712
    :pswitch_8c
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 713
    goto :goto_f2

    .line 709
    :pswitch_93
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeGroupNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 710
    goto :goto_f2

    .line 706
    :pswitch_9a
    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBoolNoTag(Z)V

    .line 707
    goto :goto_f2

    .line 703
    :pswitch_a5
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 704
    goto :goto_f2

    .line 700
    :pswitch_b0
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 701
    goto :goto_f2

    .line 697
    :pswitch_bb
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    .line 698
    goto :goto_f2

    .line 694
    :pswitch_c6
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 695
    goto :goto_f2

    .line 691
    :pswitch_d1
    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeInt64NoTag(J)V

    .line 692
    goto :goto_f2

    .line 688
    :pswitch_dc
    move-object v0, p2

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFloatNoTag(F)V

    .line 689
    goto :goto_f2

    .line 685
    :pswitch_e7
    move-object v0, p2

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeDoubleNoTag(D)V

    .line 686
    nop

    .line 752
    :goto_f2
    return-void

    nop

    :pswitch_data_f4
    .packed-switch 0x1
        :pswitch_e7
        :pswitch_dc
        :pswitch_d1
        :pswitch_c6
        :pswitch_bb
        :pswitch_b0
        :pswitch_a5
        :pswitch_9a
        :pswitch_93
        :pswitch_8c
        :pswitch_79
        :pswitch_65
        :pswitch_59
        :pswitch_4d
        :pswitch_41
        :pswitch_35
        :pswitch_29
        :pswitch_d
    .end packed-switch
.end method

.method public static blacklist writeField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 11
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "*>;",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 760
    .local p0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<*>;"
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    .line 761
    .local v0, "type":Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v1

    .line 762
    .local v1, "number":I
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 763
    move-object v2, p1

    check-cast v2, Ljava/util/List;

    .line 764
    .local v2, "valueList":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 765
    .local v3, "valueListSize":I
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isPacked()Z

    move-result v4

    if-eqz v4, :cond_47

    .line 766
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_22

    .line 768
    return-void

    .line 770
    :cond_22
    const/4 v4, 0x2

    invoke-virtual {p2, v1, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 772
    const/4 v4, 0x0

    .line 773
    .local v4, "dataSize":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_28
    if-ge v5, v3, :cond_36

    .line 774
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 775
    .local v6, "element":Ljava/lang/Object;
    invoke-static {v0, v6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSizeNoTag(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)I

    move-result v7

    add-int/2addr v4, v7

    .line 773
    .end local v6    # "element":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 777
    .end local v5    # "i":I
    :cond_36
    invoke-virtual {p2, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 779
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_3a
    if-ge v5, v3, :cond_46

    .line 780
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 781
    .restart local v6    # "element":Ljava/lang/Object;
    invoke-static {p2, v0, v6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElementNoTag(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    .line 779
    .end local v6    # "element":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_3a

    .line 783
    .end local v4    # "dataSize":I
    .end local v5    # "i":I
    :cond_46
    goto :goto_54

    .line 784
    :cond_47
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_48
    if-ge v4, v3, :cond_54

    .line 785
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 786
    .local v5, "element":Ljava/lang/Object;
    invoke-static {p2, v0, v1, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElement(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    .line 784
    .end local v5    # "element":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 789
    .end local v2    # "valueList":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v3    # "valueListSize":I
    .end local v4    # "i":I
    :cond_54
    :goto_54
    goto :goto_67

    .line 790
    :cond_55
    instance-of v2, p1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v2, :cond_64

    .line 791
    move-object v2, p1

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/LazyField;->getValue()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v2

    invoke-static {p2, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElement(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    goto :goto_67

    .line 793
    :cond_64
    invoke-static {p2, v0, v1, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElement(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    .line 796
    :goto_67
    return-void
.end method

.method private blacklist writeMessageSetTo(Ljava/util/Map$Entry;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 7
    .param p2, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 631
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    .line 632
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v1

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v1, v2, :cond_48

    .line 633
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v1

    if-nez v1, :cond_48

    .line 634
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isPacked()Z

    move-result v1

    if-nez v1, :cond_48

    .line 635
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 636
    .local v1, "value":Ljava/lang/Object;
    instance-of v2, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v2, :cond_37

    .line 637
    move-object v2, v1

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/LazyField;->toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    .line 638
    .local v2, "valueBytes":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v3

    invoke-virtual {p2, v3, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeRawMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 639
    .end local v2    # "valueBytes":Landroid/net/http/internal/com/google/protobuf/ByteString;
    goto :goto_47

    .line 640
    :cond_37
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v2

    move-object v3, v1

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 642
    .end local v1    # "value":Ljava/lang/Object;
    :goto_47
    goto :goto_4f

    .line 643
    :cond_48
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 645
    :goto_4f
    return-void
.end method


# virtual methods
.method public blacklist addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V
    .registers 6
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 377
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 382
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 384
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 386
    .local v0, "existingValue":Ljava/lang/Object;
    if-nez v0, :cond_1a

    .line 387
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 388
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v2, p1, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    .line 390
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_1a
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    .line 393
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :goto_1d
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 394
    return-void

    .line 378
    .end local v0    # "existingValue":Ljava/lang/Object;
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "addRepeatedField() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist clear()V
    .registers 2

    .line 176
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->clear()V

    .line 177
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    .line 178
    return-void
.end method

.method public blacklist clearField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 314
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 316
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    .line 318
    :cond_10
    return-void
.end method

.method public blacklist clone()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;"
        }
    .end annotation

    .line 159
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->newFieldSet()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 160
    .local v0, "clone":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v1

    .line 161
    .local v1, "n":I
    const/4 v2, 0x0

    .line 165
    .local v2, "i":I
    :goto_b
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 161
    if-ge v2, v1, :cond_23

    .line 162
    invoke-virtual {v3, v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v3

    .line 163
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 161
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 165
    .end local v2    # "i":I
    :cond_23
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 166
    .restart local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 167
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_2b

    .line 168
    :cond_45
    iget-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    iput-boolean v2, v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    .line 169
    return-object v0
.end method

.method public bridge synthetic whitelist test-api clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 29
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->clone()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    return-object v0
.end method

.method blacklist descendingIterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 241
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 242
    invoke-static {}, Ljava/util/Collections;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 244
    :cond_b
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    if-eqz v0, :cond_1f

    .line 245
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LazyField$LazyIterator;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->descendingEntrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyField$LazyIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0

    .line 247
    :cond_1f
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->descendingEntrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 132
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    if-ne p0, p1, :cond_4

    .line 133
    const/4 v0, 0x1

    return v0

    .line 136
    :cond_4
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/FieldSet;

    if-nez v0, :cond_a

    .line 137
    const/4 v0, 0x0

    return v0

    .line 140
    :cond_a
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 141
    .local v0, "other":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<*>;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public blacklist getAllFields()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "TT;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 182
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    .line 190
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 182
    if-eqz v0, :cond_19

    .line 183
    nop

    .line 184
    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->cloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    .line 185
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isImmutable()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 186
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->makeImmutable()V

    .line 188
    :cond_18
    return-object v0

    .line 190
    .end local v0    # "result":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    :cond_19
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isImmutable()Z

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    if-eqz v0, :cond_22

    goto :goto_26

    :cond_22
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    :goto_26
    return-object v1
.end method

.method public blacklist getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 265
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 266
    .local v0, "o":Ljava/lang/Object;
    instance-of v1, v0, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v1, :cond_12

    .line 267
    move-object v1, v0

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/LazyField;->getValue()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    return-object v1

    .line 269
    :cond_12
    return-object v0
.end method

.method public blacklist getMessageSetSerializedSize()I
    .registers 6

    .line 817
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    const/4 v0, 0x0

    .line 818
    .local v0, "size":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v1

    .line 819
    .local v1, "n":I
    const/4 v2, 0x0

    .line 822
    .local v2, "i":I
    :goto_8
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 819
    if-ge v2, v1, :cond_18

    .line 820
    invoke-virtual {v3, v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v3

    invoke-direct {p0, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getMessageSetSerializedSize(Ljava/util/Map$Entry;)I

    move-result v3

    add-int/2addr v0, v3

    .line 819
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 822
    .end local v2    # "i":I
    :cond_18
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 823
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-direct {p0, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getMessageSetSerializedSize(Ljava/util/Map$Entry;)I

    move-result v4

    add-int/2addr v0, v4

    .line 824
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_20

    .line 825
    :cond_32
    return v0
.end method

.method public blacklist getRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;I)Ljava/lang/Object;
    .registers 5
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 337
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 342
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 344
    .local v0, "value":Ljava/lang/Object;
    if-eqz v0, :cond_14

    .line 347
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 345
    :cond_14
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1

    .line 338
    .end local v0    # "value":Ljava/lang/Object;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "getRepeatedField() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getRepeatedFieldCount(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 322
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 327
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 328
    .local v0, "value":Ljava/lang/Object;
    if-nez v0, :cond_e

    .line 329
    const/4 v1, 0x0

    return v1

    .line 331
    :cond_e
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    return v1

    .line 323
    .end local v0    # "value":Ljava/lang/Object;
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "getRepeatedField() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getSerializedSize()I
    .registers 7

    .line 803
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    const/4 v0, 0x0

    .line 804
    .local v0, "size":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v1

    .line 805
    .local v1, "n":I
    const/4 v2, 0x0

    .line 809
    .local v2, "i":I
    :goto_8
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 805
    if-ge v2, v1, :cond_22

    .line 806
    invoke-virtual {v3, v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v3

    .line 807
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeFieldSize(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    .line 805
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 809
    .end local v2    # "i":I
    :cond_22
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 810
    .restart local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeFieldSize(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    .line 811
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_2a

    .line 812
    :cond_46
    return v0
.end method

.method public blacklist hasField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 252
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-nez v0, :cond_12

    .line 256
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0

    .line 253
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "hasField() can only be called on non-repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 146
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->hashCode()I

    move-result v0

    return v0
.end method

.method blacklist isEmpty()Z
    .registers 2

    .line 93
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public blacklist isImmutable()Z
    .registers 2

    .line 126
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isImmutable:Z

    return v0
.end method

.method public blacklist isInitialized()Z
    .registers 6

    .line 450
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 451
    .local v0, "n":I
    const/4 v1, 0x0

    .line 456
    .local v1, "i":I
    :goto_7
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 451
    const/4 v3, 0x0

    if-ge v1, v0, :cond_1a

    .line 452
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isInitialized(Ljava/util/Map$Entry;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 453
    return v3

    .line 451
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 456
    .end local v1    # "i":I
    :cond_1a
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 457
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isInitialized(Ljava/util/Map$Entry;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 458
    return v3

    .line 460
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    :cond_35
    goto :goto_22

    .line 461
    :cond_36
    const/4 v1, 0x1

    return v1
.end method

.method public blacklist iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 225
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 226
    invoke-static {}, Ljava/util/Collections;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 228
    :cond_b
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    if-eqz v0, :cond_1f

    .line 229
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LazyField$LazyIterator;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyField$LazyIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0

    .line 231
    :cond_1f
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method blacklist lazyFieldCorrupted(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 274
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 275
    .local v0, "o":Ljava/lang/Object;
    instance-of v1, v0, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v1, :cond_15

    move-object v1, v0

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/LazyField;->isCorrupted()Z

    move-result v1

    if-eqz v1, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    return v1
.end method

.method public blacklist makeImmutable()V
    .registers 6

    .line 98
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isImmutable:Z

    if-eqz v0, :cond_5

    .line 99
    return-void

    .line 101
    :cond_5
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 102
    .local v0, "n":I
    const/4 v1, 0x0

    .line 109
    .local v1, "i":I
    :goto_c
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 102
    if-ge v1, v0, :cond_25

    .line 103
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    .line 104
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 105
    .local v3, "value":Ljava/lang/Object;
    instance-of v4, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    if-eqz v4, :cond_22

    .line 106
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 102
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    .end local v3    # "value":Ljava/lang/Object;
    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 109
    .end local v1    # "i":I
    :cond_25
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 110
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 111
    .restart local v3    # "value":Ljava/lang/Object;
    instance-of v4, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    if-eqz v4, :cond_47

    .line 112
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 114
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    .end local v3    # "value":Ljava/lang/Object;
    :cond_47
    goto :goto_2d

    .line 115
    :cond_48
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->makeImmutable()V

    .line 116
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isImmutable:Z

    .line 117
    return-void
.end method

.method public blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/FieldSet;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;)V"
        }
    .end annotation

    .line 514
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "other":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 515
    .local v0, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_15

    .line 516
    iget-object v2, p1, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->mergeFromField(Ljava/util/Map$Entry;)V

    .line 515
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 518
    .end local v1    # "i":I
    :cond_15
    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 519
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->mergeFromField(Ljava/util/Map$Entry;)V

    .line 520
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_1f

    .line 521
    :cond_2f
    return-void
.end method

.method public blacklist setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V
    .registers 8
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 284
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 285
    instance-of v0, p2, Ljava/util/List;

    if-eqz v0, :cond_28

    .line 292
    move-object v0, p2

    check-cast v0, Ljava/util/List;

    .line 293
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 295
    .local v1, "listSize":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 296
    .local v2, "newList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    if-ge v3, v1, :cond_26

    .line 297
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 298
    .local v4, "element":Ljava/lang/Object;
    invoke-direct {p0, p1, v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 299
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    .end local v4    # "element":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 301
    .end local v3    # "i":I
    :cond_26
    move-object p2, v2

    .line 302
    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v1    # "listSize":I
    .end local v2    # "newList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    goto :goto_33

    .line 286
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Wrong object type used with protocol message reflection."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 303
    :cond_30
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 306
    :goto_33
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v0, :cond_3a

    .line 307
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasLazyField:Z

    .line 309
    :cond_3a
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    return-void
.end method

.method public blacklist setRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;ILjava/lang/Object;)V
    .registers 6
    .param p2, "index"    # I
    .param p3, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 357
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 362
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 363
    .local v0, "list":Ljava/lang/Object;
    if-eqz v0, :cond_16

    .line 367
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 368
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, p2, p3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 369
    return-void

    .line 364
    :cond_16
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1

    .line 358
    .end local v0    # "list":Ljava/lang/Object;
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "getRepeatedField() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist writeMessageSetTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 5
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 620
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 621
    .local v0, "n":I
    const/4 v1, 0x0

    .line 624
    .local v1, "i":I
    :goto_7
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 621
    if-ge v1, v0, :cond_15

    .line 622
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeMessageSetTo(Ljava/util/Map$Entry;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 621
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 624
    .end local v1    # "i":I
    :cond_15
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 625
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-direct {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeMessageSetTo(Ljava/util/Map$Entry;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 626
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_1d

    .line 627
    :cond_2d
    return-void
.end method

.method public blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 7
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 608
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 609
    .local v0, "n":I
    const/4 v1, 0x0

    .line 613
    .local v1, "i":I
    :goto_7
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 609
    if-ge v1, v0, :cond_1f

    .line 610
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    .line 611
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 609
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 613
    .end local v1    # "i":I
    :cond_1f
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 614
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 615
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_27

    .line 616
    :cond_41
    return-void
.end method
