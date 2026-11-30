.class public Landroid/net/http/internal/com/google/protobuf/MapEntryLite;
.super Ljava/lang/Object;
.source "MapEntryLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final blacklist KEY_FIELD_NUMBER:I = 0x1

.field private static final blacklist VALUE_FIELD_NUMBER:I = 0x2


# instance fields
.field private final blacklist key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field private final blacklist metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private final blacklist value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;TK;TV;)V"
        }
    .end annotation

    .line 58
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    .local p1, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p2, "key":Ljava/lang/Object;, "TK;"
    .local p3, "value":Ljava/lang/Object;, "TV;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    .line 60
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->key:Ljava/lang/Object;

    .line 61
    iput-object p3, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->value:Ljava/lang/Object;

    .line 62
    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V
    .registers 6
    .param p1, "keyType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p3, "valueType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "TK;",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "TV;)V"
        }
    .end annotation

    .line 51
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    .local p2, "defaultKey":Ljava/lang/Object;, "TK;"
    .local p4, "defaultValue":Ljava/lang/Object;, "TV;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;-><init>(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    .line 53
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->key:Ljava/lang/Object;

    .line 54
    iput-object p4, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->value:Ljava/lang/Object;

    .line 55
    return-void
.end method

.method static blacklist computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;TK;TV;)I"
        }
    .end annotation

    .line 91
    .local p0, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p1, "key":Ljava/lang/Object;, "TK;"
    .local p2, "value":Ljava/lang/Object;, "TV;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x1

    invoke-static {v0, v1, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSize(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)I

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 92
    const/4 v2, 0x2

    invoke-static {v1, v2, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->computeElementSize(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    .line 91
    return v0
.end method

.method public static blacklist newDefaultInstance(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite;
    .registers 5
    .param p0, "keyType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p2, "valueType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "TK;",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "TV;)",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<",
            "TK;TV;>;"
        }
    .end annotation

    .line 81
    .local p1, "defaultKey":Ljava/lang/Object;, "TK;"
    .local p3, "defaultValue":Ljava/lang/Object;, "TV;"
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;-><init>(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    return-object v0
.end method

.method static blacklist parseEntry(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/util/Map$Entry;
    .registers 8
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    .local p1, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 152
    .local v0, "key":Ljava/lang/Object;, "TK;"
    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 154
    .local v1, "value":Ljava/lang/Object;, "TV;"
    :goto_4
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v2

    .line 155
    .local v2, "tag":I
    if-nez v2, :cond_b

    .line 156
    goto :goto_3a

    .line 158
    :cond_b
    iget-object v3, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v3

    if-ne v2, v3, :cond_1f

    .line 159
    iget-object v3, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-static {p0, p2, v3, v0}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->parseField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_40

    .line 160
    :cond_1f
    iget-object v3, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v3

    if-ne v2, v3, :cond_33

    .line 161
    iget-object v3, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-static {p0, p2, v3, v1}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->parseField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_40

    .line 163
    :cond_33
    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result v3

    if-nez v3, :cond_40

    .line 164
    nop

    .line 168
    .end local v2    # "tag":I
    :goto_3a
    new-instance v2, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {v2, v0, v1}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    .line 167
    :cond_40
    :goto_40
    goto :goto_4
.end method

.method static blacklist parseField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p2, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "TT;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    .local p3, "value":Ljava/lang/Object;, "TT;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_32

    .line 112
    const/4 v0, 0x1

    invoke-static {p0, p2, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->readPrimitiveField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 110
    :pswitch_11
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Groups are not allowed in maps."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 108
    :pswitch_19
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 104
    :pswitch_22
    move-object v0, p3

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    .line 105
    .local v0, "subBuilder":Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    invoke-virtual {p0, v0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 106
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_22
        :pswitch_19
        :pswitch_11
    .end packed-switch
.end method

.method static blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .param p0, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;TK;TV;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    .local p1, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p2, "key":Ljava/lang/Object;, "TK;"
    .local p3, "value":Ljava/lang/Object;, "TV;"
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElement(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    .line 87
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v1, 0x2

    invoke-static {p0, v0, v1, p3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeElement(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    .line 88
    return-void
.end method


# virtual methods
.method public blacklist computeMessageSize(ILjava/lang/Object;Ljava/lang/Object;)I
    .registers 6
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITK;TV;)I"
        }
    .end annotation

    .line 134
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    .local p2, "key":Ljava/lang/Object;, "TK;"
    .local p3, "value":Ljava/lang/Object;, "TV;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    .line 136
    invoke-static {v1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    .line 135
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 134
    return v0
.end method

.method public blacklist getKey()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 65
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->key:Ljava/lang/Object;

    return-object v0
.end method

.method blacklist getMetadata()Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;"
        }
    .end annotation

    .line 206
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    return-object v0
.end method

.method public blacklist getValue()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 69
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public blacklist parseEntry(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/util/Map$Entry;
    .registers 5
    .param p1, "bytes"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->newCodedInput()Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    invoke-static {v0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->parseEntry(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseInto(Landroid/net/http/internal/com/google/protobuf/MapFieldLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 11
    .param p2, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "TK;TV;>;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    .local p1, "map":Landroid/net/http/internal/com/google/protobuf/MapFieldLite;, "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<TK;TV;>;"
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readRawVarint32()I

    move-result v0

    .line 179
    .local v0, "length":I
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->pushLimit(I)I

    move-result v1

    .line 180
    .local v1, "oldLimit":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    iget-object v2, v2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 181
    .local v2, "key":Ljava/lang/Object;, "TK;"
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    iget-object v3, v3, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 184
    .local v3, "value":Ljava/lang/Object;, "TV;"
    :goto_10
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v4

    .line 185
    .local v4, "tag":I
    if-nez v4, :cond_17

    .line 186
    goto :goto_4c

    .line 188
    :cond_17
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    iget-object v5, v5, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v5

    .line 190
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    .line 188
    if-ne v4, v5, :cond_2f

    .line 189
    iget-object v5, v6, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-static {p2, p3, v5, v2}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->parseField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_57

    .line 190
    :cond_2f
    iget-object v5, v6, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v5

    const/4 v6, 0x2

    invoke-static {v6, v5}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v5

    if-ne v4, v5, :cond_45

    .line 191
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    iget-object v5, v5, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-static {p2, p3, v5, v3}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->parseField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_57

    .line 193
    :cond_45
    invoke-virtual {p2, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result v5

    if-nez v5, :cond_57

    .line 194
    nop

    .line 199
    .end local v4    # "tag":I
    :goto_4c
    const/4 v4, 0x0

    invoke-virtual {p2, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 200
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->popLimit(I)V

    .line 201
    invoke-virtual {p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    return-void

    .line 197
    :cond_57
    :goto_57
    goto :goto_10
.end method

.method public blacklist serializeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .param p2, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;",
            "ITK;TV;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    .local p3, "key":Ljava/lang/Object;, "TK;"
    .local p4, "value":Ljava/lang/Object;, "TV;"
    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 124
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    invoke-static {v0, p3, p4}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 125
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->metadata:Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    invoke-static {p1, v0, p3, p4}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 126
    return-void
.end method
