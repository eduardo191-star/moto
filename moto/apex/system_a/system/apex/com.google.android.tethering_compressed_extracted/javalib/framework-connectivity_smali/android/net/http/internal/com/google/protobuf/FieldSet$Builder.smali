.class final Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;
.super Ljava/lang/Object;
.source "FieldSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/FieldSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
        "TT;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private blacklist fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;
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

.field private blacklist hasNestedBuilders:Z

.field private blacklist isMutable:Z


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 981
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->newFieldMap()Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V

    .line 982
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/FieldSet-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;-><init>()V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<",
            "TT;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 984
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "fields":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 985
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 986
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->isMutable:Z

    .line 987
    return-void
.end method

.method private blacklist buildImpl(Z)Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 5
    .param p1, "partial"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;"
        }
    .end annotation

    .line 1010
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1011
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->emptySet()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    return-object v0

    .line 1013
    :cond_d
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->isMutable:Z

    .line 1014
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 1015
    .local v1, "fieldsForBuild":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    iget-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    if-eqz v2, :cond_1f

    .line 1017
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 1018
    invoke-static {v2, v0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v1

    .line 1019
    invoke-static {v1, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilders(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;Z)V

    .line 1021
    :cond_1f
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/FieldSet;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;-><init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;Landroid/net/http/internal/com/google/protobuf/FieldSet-IA;)V

    .line 1022
    .local v0, "fieldSet":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    iget-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasLazyField:Z

    invoke-static {v0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$fputhasLazyField(Landroid/net/http/internal/com/google/protobuf/FieldSet;Z)V

    .line 1023
    return-object v0
.end method

.method private blacklist ensureIsMutable()V
    .registers 4

    .line 1145
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->isMutable:Z

    if-nez v0, :cond_10

    .line 1146
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 1147
    iput-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->isMutable:Z

    .line 1149
    :cond_10
    return-void
.end method

.method public static blacklist fromFieldSet(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;)",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<",
            "TT;>;"
        }
    .end annotation

    .line 1091
    .local p0, "fieldSet":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$fgetfields(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v1

    .line 1093
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V

    .line 1095
    .local v0, "builder":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$fgethasLazyField(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Z

    move-result v1

    iput-boolean v1, v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasLazyField:Z

    .line 1096
    return-object v0
.end method

.method private blacklist mergeFromField(Ljava/util/Map$Entry;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1355
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    .line 1356
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 1357
    .local v1, "otherValue":Ljava/lang/Object;
    instance-of v2, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    .line 1359
    .local v2, "isLazyField":Z
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v3

    if-eqz v3, :cond_48

    .line 1360
    if-nez v2, :cond_40

    .line 1363
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 1364
    .local v3, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    move-object v4, v1

    check-cast v4, Ljava/util/List;

    .line 1365
    .local v4, "otherList":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 1366
    .local v5, "otherListSize":I
    if-nez v3, :cond_2e

    .line 1367
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v6

    .line 1368
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v6, v0, v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1370
    :cond_2e
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2f
    if-ge v6, v5, :cond_3f

    .line 1371
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 1372
    .local v7, "element":Ljava/lang/Object;
    invoke-static {v7}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1370
    .end local v7    # "element":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 1374
    .end local v3    # "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v4    # "otherList":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v5    # "otherListSize":I
    .end local v6    # "i":I
    :cond_3f
    goto :goto_a1

    .line 1361
    :cond_40
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Lazy fields can not be repeated"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1374
    :cond_48
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v3

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v3, v4, :cond_96

    .line 1375
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v3

    .line 1376
    .local v3, "value":Ljava/lang/Object;
    if-nez v3, :cond_65

    .line 1378
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1379
    if-eqz v2, :cond_95

    .line 1380
    const/4 v4, 0x1

    iput-boolean v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasLazyField:Z

    goto :goto_95

    .line 1384
    :cond_65
    instance-of v4, v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v4, :cond_70

    .line 1386
    move-object v4, v1

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/LazyField;->getValue()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    .line 1388
    :cond_70
    instance-of v4, v3, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-eqz v4, :cond_7e

    .line 1389
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-object v5, v1

    check-cast v5, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->internalMergeFrom(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    goto :goto_95

    .line 1391
    :cond_7e
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 1393
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v4

    move-object v5, v1

    check-cast v5, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->internalMergeFrom(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v4

    .line 1394
    invoke-interface {v4}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    .line 1395
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v4, v0, v3}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1398
    .end local v3    # "value":Ljava/lang/Object;
    :cond_95
    :goto_95
    goto :goto_a1

    .line 1399
    :cond_96
    if-nez v2, :cond_a2

    .line 1402
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneIfMutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1404
    :goto_a1
    return-void

    .line 1400
    :cond_a2
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Lazy fields must be message-valued"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static blacklist replaceBuilder(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 4
    .param p0, "value"    # Ljava/lang/Object;
    .param p1, "partial"    # Z

    .line 1079
    instance-of v0, p0, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-nez v0, :cond_5

    .line 1080
    return-object p0

    .line 1082
    :cond_5
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 1083
    .local v0, "builder":Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    if-eqz p1, :cond_f

    .line 1084
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    return-object v1

    .line 1086
    :cond_f
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist replaceBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 8
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "partial"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(TT;",
            "Ljava/lang/Object;",
            "Z)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1044
    .local p0, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    if-nez p1, :cond_3

    .line 1045
    return-object p1

    .line 1047
    :cond_3
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v0, v1, :cond_5a

    .line 1048
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 1049
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_38

    .line 1055
    move-object v0, p1

    check-cast v0, Ljava/util/List;

    .line 1056
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_19
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_37

    .line 1057
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1058
    .local v2, "oldElement":Ljava/lang/Object;
    invoke-static {v2, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilder(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v3

    .line 1059
    .local v3, "newElement":Ljava/lang/Object;
    if-eq v3, v2, :cond_34

    .line 1064
    if-ne v0, p1, :cond_31

    .line 1065
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v4

    .line 1067
    :cond_31
    invoke-interface {v0, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1056
    .end local v2    # "oldElement":Ljava/lang/Object;
    .end local v3    # "newElement":Ljava/lang/Object;
    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 1070
    .end local v1    # "i":I
    :cond_37
    return-object v0

    .line 1050
    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_38
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Repeated field should contains a List but actually contains type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1052
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1072
    :cond_55
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilder(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1075
    :cond_5a
    return-object p1
.end method

.method private static blacklist replaceBuilders(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;Z)V
    .registers 5
    .param p1, "partial"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(",
            "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<",
            "TT;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1028
    .local p0, "fieldMap":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 1029
    .local v0, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_11

    .line 1030
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilders(Ljava/util/Map$Entry;Z)V

    .line 1029
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 1032
    .end local v1    # "i":I
    :cond_11
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1033
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-static {v2, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilders(Ljava/util/Map$Entry;Z)V

    .line 1034
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_19

    .line 1035
    :cond_29
    return-void
.end method

.method private static blacklist replaceBuilders(Ljava/util/Map$Entry;Z)V
    .registers 4
    .param p1, "partial"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TT;>;>(",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1039
    .local p0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1040
    return-void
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

    .line 1302
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smisValidType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 1304
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v0, v1, :cond_1b

    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-eqz v0, :cond_1b

    .line 1306
    return-void

    .line 1308
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 1312
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1313
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v2

    .line 1314
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 1309
    const-string v2, "Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1316
    :cond_43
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

    .line 1272
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->ensureIsMutable()V

    .line 1273
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 1278
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    if-nez v0, :cond_14

    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-eqz v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v0, 0x1

    :goto_15
    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    .line 1280
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1282
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 1284
    .local v0, "existingValue":Ljava/lang/Object;
    if-nez v0, :cond_2b

    .line 1285
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1286
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v2, p1, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e

    .line 1288
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_2b
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    .line 1291
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :goto_2e
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1292
    return-void

    .line 1274
    .end local v0    # "existingValue":Ljava/lang/Object;
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "addRepeatedField() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist build()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;"
        }
    .end annotation

    .line 995
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->buildImpl(Z)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    return-object v0
.end method

.method public blacklist buildPartial()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "TT;>;"
        }
    .end annotation

    .line 1000
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->buildImpl(Z)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    return-object v0
.end method

.method public blacklist clearField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 1189
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->ensureIsMutable()V

    .line 1190
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1191
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1192
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasLazyField:Z

    .line 1194
    :cond_13
    return-void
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

    .line 1103
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasLazyField:Z

    .line 1113
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 1103
    if-eqz v0, :cond_1d

    .line 1104
    nop

    .line 1105
    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smcloneAllFieldsMap(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;ZZ)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    .line 1106
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isImmutable()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1107
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->makeImmutable()V

    goto :goto_1c

    .line 1109
    :cond_19
    invoke-static {v0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilders(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;Z)V

    .line 1111
    :goto_1c
    return-object v0

    .line 1113
    .end local v0    # "result":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TT;Ljava/lang/Object;>;"
    :cond_1d
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->isImmutable()Z

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    if-eqz v0, :cond_26

    goto :goto_2a

    :cond_26
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    :goto_2a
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

    .line 1131
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 1132
    .local v0, "value":Ljava/lang/Object;
    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method blacklist getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1137
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1138
    .local v0, "o":Ljava/lang/Object;
    instance-of v1, v0, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v1, :cond_12

    .line 1139
    move-object v1, v0

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/LazyField;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/LazyField;->getValue()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    return-object v1

    .line 1141
    :cond_12
    return-object v0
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

    .line 1217
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    if-eqz v0, :cond_7

    .line 1218
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->ensureIsMutable()V

    .line 1220
    :cond_7
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getRepeatedFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;I)Ljava/lang/Object;

    move-result-object v0

    .line 1221
    .local v0, "value":Ljava/lang/Object;
    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->replaceBuilder(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method blacklist getRepeatedFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;I)Ljava/lang/Object;
    .registers 5
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1229
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1234
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 1236
    .local v0, "value":Ljava/lang/Object;
    if-eqz v0, :cond_14

    .line 1239
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 1237
    :cond_14
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1

    .line 1230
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

    .line 1200
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1205
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 1206
    .local v0, "value":Ljava/lang/Object;
    if-nez v0, :cond_e

    .line 1207
    const/4 v1, 0x0

    return v1

    .line 1209
    :cond_e
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    return v1

    .line 1201
    .end local v0    # "value":Ljava/lang/Object;
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "getRepeatedFieldCount() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist hasField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 1118
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-nez v0, :cond_12

    .line 1122
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0

    .line 1119
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "hasField() can only be called on non-repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isInitialized()Z
    .registers 6

    .line 1324
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 1325
    .local v0, "n":I
    const/4 v1, 0x0

    .line 1330
    .local v1, "i":I
    :goto_7
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    .line 1325
    const/4 v3, 0x0

    if-ge v1, v0, :cond_1a

    .line 1326
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smisInitialized(Ljava/util/Map$Entry;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 1327
    return v3

    .line 1325
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1330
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

    .line 1331
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$smisInitialized(Ljava/util/Map$Entry;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 1332
    return v3

    .line 1334
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    :cond_35
    goto :goto_22

    .line 1335
    :cond_36
    const/4 v1, 0x1

    return v1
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

    .line 1342
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "other":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->ensureIsMutable()V

    .line 1343
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$fgetfields(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getNumArrayEntries()I

    move-result v0

    .line 1344
    .local v0, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    if-ge v1, v0, :cond_1c

    .line 1345
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$fgetfields(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getArrayEntryAt(I)Ljava/util/Map$Entry;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->mergeFromField(Ljava/util/Map$Entry;)V

    .line 1344
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 1347
    .end local v1    # "i":I
    :cond_1c
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->-$$Nest$fgetfields(Landroid/net/http/internal/com/google/protobuf/FieldSet;)Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->getOverflowEntries()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1348
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->mergeFromField(Ljava/util/Map$Entry;)V

    .line 1349
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TT;Ljava/lang/Object;>;"
    goto :goto_28

    .line 1350
    :cond_38
    return-void
.end method

.method public blacklist setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V
    .registers 10
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 1158
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->ensureIsMutable()V

    .line 1159
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_40

    .line 1160
    instance-of v0, p2, Ljava/util/List;

    if-eqz v0, :cond_38

    .line 1167
    new-instance v0, Ljava/util/ArrayList;

    move-object v3, p2

    check-cast v3, Ljava/util/List;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1168
    .local v0, "newList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 1169
    .local v3, "newListSize":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1c
    if-ge v4, v3, :cond_36

    .line 1170
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 1171
    .local v5, "element":Ljava/lang/Object;
    invoke-direct {p0, p1, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1172
    iget-boolean v6, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    if-nez v6, :cond_30

    instance-of v6, v5, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-eqz v6, :cond_2e

    goto :goto_30

    :cond_2e
    move v6, v1

    goto :goto_31

    :cond_30
    :goto_30
    move v6, v2

    :goto_31
    iput-boolean v6, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    .line 1169
    .end local v5    # "element":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 1174
    .end local v4    # "i":I
    :cond_36
    move-object p2, v0

    .line 1175
    .end local v0    # "newList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v3    # "newListSize":I
    goto :goto_43

    .line 1161
    :cond_38
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Wrong object type used with protocol message reflection."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1176
    :cond_40
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1179
    :goto_43
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LazyField;

    if-eqz v0, :cond_49

    .line 1180
    iput-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasLazyField:Z

    .line 1182
    :cond_49
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    if-nez v0, :cond_51

    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-eqz v0, :cond_52

    :cond_51
    move v1, v2

    :cond_52
    iput-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    .line 1184
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->fields:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1185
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

    .line 1249
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;, "Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder<TT;>;"
    .local p1, "descriptor":Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;, "TT;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->ensureIsMutable()V

    .line 1250
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1255
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    if-nez v0, :cond_14

    instance-of v0, p3, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    if-eqz v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v0, 0x1

    :goto_15
    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->hasNestedBuilders:Z

    .line 1257
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->getFieldAllowBuilders(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v0

    .line 1258
    .local v0, "list":Ljava/lang/Object;
    if-eqz v0, :cond_27

    .line 1262
    invoke-direct {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/FieldSet$Builder;->verifyType(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1263
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, p2, p3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1264
    return-void

    .line 1259
    :cond_27
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1

    .line 1251
    .end local v0    # "list":Ljava/lang/Object;
    :cond_2d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "getRepeatedField() can only be called on repeated fields."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
