.class final Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite;
.super Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
.source "ExtensionSchemaLite.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;-><init>()V

    return-void
.end method


# virtual methods
.method blacklist extensionNumber(Ljava/util/Map$Entry;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "**>;)I"
        }
    .end annotation

    .line 307
    .local p1, "extension":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<**>;"
    nop

    .line 308
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 309
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    return v1
.end method

.method blacklist findExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Ljava/lang/Object;
    .registers 5
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p2, "defaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p3, "number"    # I

    .line 518
    invoke-virtual {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    return-object v0
.end method

.method blacklist getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 3
    .param p1, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;"
        }
    .end annotation

    .line 27
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v0, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    return-object v0
.end method

.method blacklist getMutableExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 3
    .param p1, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;"
        }
    .end annotation

    .line 37
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    return-object v0
.end method

.method blacklist hasExtensions(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Z
    .registers 3
    .param p1, "prototype"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 22
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    return v0
.end method

.method blacklist makeImmutable(Ljava/lang/Object;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/Object;

    .line 42
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->makeImmutable()V

    .line 43
    return-void
.end method

.method blacklist parseExtension(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/FieldSet;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 16
    .param p1, "containerMessage"    # Ljava/lang/Object;
    .param p2, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p3, "extensionObject"    # Ljava/lang/Object;
    .param p4, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;TUB;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;)TUB;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    .local p5, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p7, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    move-object v0, p3

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    .line 57
    .local v0, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getNumber()I

    move-result v2

    .line 59
    .local v2, "fieldNumber":I
    iget-object v1, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_125

    iget-object v1, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v1

    if-eqz v1, :cond_125

    .line 60
    const/4 v7, 0x0

    .line 61
    .local v7, "value":Ljava/lang/Object;
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v3

    aget v1, v1, v3

    packed-switch v1, :pswitch_data_298

    .line 169
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local v1, "containerMessage":Ljava/lang/Object;
    .local v5, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v6, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "Type cannot be packed: "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    iget-object p7, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 170
    invoke-virtual {p7}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object p7

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-direct {p1, p6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 155
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local p1    # "containerMessage":Ljava/lang/Object;
    .restart local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_49
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 156
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2, v3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 157
    iget-object v1, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 162
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getEnumType()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    move-result-object v4

    .line 158
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p6

    .line 165
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object p1, v3

    .line 166
    .end local v7    # "value":Ljava/lang/Object;
    .local p1, "value":Ljava/lang/Object;
    goto/16 :goto_11e

    .line 148
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v3    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_61
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 149
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    .line 150
    move-object p6, p1

    .line 151
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 141
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_70
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 142
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    .line 143
    move-object p6, p1

    .line 144
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 134
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_7f
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 135
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    .line 136
    move-object p6, p1

    .line 137
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 127
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_8e
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 128
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V

    .line 129
    move-object p6, p1

    .line 130
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 120
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_9d
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 121
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    .line 122
    move-object p6, p1

    .line 123
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 113
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_ac
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 114
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    .line 115
    move-object p6, p1

    .line 116
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 106
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_bb
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    .line 108
    move-object p6, p1

    .line 109
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 99
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_ca
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 100
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    .line 101
    move-object p6, p1

    .line 102
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto/16 :goto_11e

    .line 92
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_d9
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 93
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    .line 94
    move-object p6, p1

    .line 95
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto :goto_11e

    .line 85
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_e7
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 86
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    .line 87
    move-object p6, p1

    .line 88
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto :goto_11e

    .line 78
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_f5
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 79
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    .line 80
    move-object p6, p1

    .line 81
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto :goto_11e

    .line 71
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_103
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 72
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    .line 73
    move-object p6, p1

    .line 74
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    goto :goto_11e

    .line 64
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v7    # "value":Ljava/lang/Object;
    .local p1, "containerMessage":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :pswitch_111
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    invoke-interface {p2, p1}, Landroid/net/http/internal/com/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    .line 66
    move-object p6, p1

    .line 67
    .end local v7    # "value":Ljava/lang/Object;
    .local p6, "value":Ljava/lang/Object;
    move-object p6, v5

    .line 172
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p1, "value":Ljava/lang/Object;
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_11e
    iget-object p7, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, p7, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 173
    .end local p1    # "value":Ljava/lang/Object;
    goto/16 :goto_297

    .line 59
    .end local v1    # "containerMessage":Ljava/lang/Object;
    .end local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p1, "containerMessage":Ljava/lang/Object;
    .restart local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    :cond_125
    move-object v1, p1

    move-object v5, p6

    move-object v6, p7

    .line 174
    .end local p1    # "containerMessage":Ljava/lang/Object;
    .end local p6    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local p7    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .restart local v1    # "containerMessage":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v6    # "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    const/4 p1, 0x0

    .line 176
    .local p1, "value":Ljava/lang/Object;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object p6

    sget-object p7, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    if-ne p6, p7, :cond_14c

    .line 177
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32()I

    move-result p6

    .line 178
    .local p6, "number":I
    iget-object p7, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p7}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getEnumType()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    move-result-object p7

    invoke-interface {p7, p6}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    move-result-object p7

    .line 179
    .local p7, "enumValue":Ljava/lang/Object;
    if-nez p7, :cond_146

    .line 180
    invoke-static {v1, v2, p6, v5, v6}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 185
    :cond_146
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 186
    .end local p6    # "number":I
    .end local p7    # "enumValue":Ljava/lang/Object;
    goto/16 :goto_269

    .line 187
    :cond_14c
    sget-object p6, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object p7

    invoke-virtual {p7}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result p7

    aget p6, p6, p7

    packed-switch p6, :pswitch_data_2b8

    goto/16 :goto_269

    .line 261
    :pswitch_15d
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result p6

    if-nez p6, :cond_18f

    .line 262
    iget-object p6, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, p6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object p6

    .line 263
    .local p6, "oldValue":Ljava/lang/Object;
    instance-of p7, p6, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    if-eqz p7, :cond_18f

    .line 264
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object p7

    invoke-virtual {p7, p6}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object p7

    .line 265
    .local p7, "extSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    move-object v3, p6

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v3

    if-nez v3, :cond_18b

    .line 266
    invoke-interface {p7}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v3

    .line 267
    .local v3, "newValue":Ljava/lang/Object;
    invoke-interface {p7, v3, p6}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 268
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, v4, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 269
    move-object p6, v3

    .line 271
    .end local v3    # "newValue":Ljava/lang/Object;
    :cond_18b
    invoke-interface {p2, p6, p7, p4}, Landroid/net/http/internal/com/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 272
    return-object v5

    .line 275
    .end local p6    # "oldValue":Ljava/lang/Object;
    .end local p7    # "extSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    :cond_18f
    nop

    .line 277
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p6

    .line 276
    invoke-interface {p2, p6, p4}, Landroid/net/http/internal/com/google/protobuf/Reader;->readMessage(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object p1

    .line 278
    goto/16 :goto_269

    .line 238
    :pswitch_19e
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result p6

    if-nez p6, :cond_1d0

    .line 239
    iget-object p6, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, p6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object p6

    .line 240
    .restart local p6    # "oldValue":Ljava/lang/Object;
    instance-of p7, p6, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    if-eqz p7, :cond_1d0

    .line 241
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object p7

    invoke-virtual {p7, p6}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object p7

    .line 242
    .restart local p7    # "extSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    move-object v3, p6

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v3

    if-nez v3, :cond_1cc

    .line 243
    invoke-interface {p7}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v3

    .line 244
    .restart local v3    # "newValue":Ljava/lang/Object;
    invoke-interface {p7, v3, p6}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 245
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, v4, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 246
    move-object p6, v3

    .line 248
    .end local v3    # "newValue":Ljava/lang/Object;
    :cond_1cc
    invoke-interface {p2, p6, p7, p4}, Landroid/net/http/internal/com/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 249
    return-object v5

    .line 252
    .end local p6    # "oldValue":Ljava/lang/Object;
    .end local p7    # "extSchema":Landroid/net/http/internal/com/google/protobuf/Schema;
    :cond_1d0
    nop

    .line 254
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p6

    .line 253
    invoke-interface {p2, p6, p4}, Landroid/net/http/internal/com/google/protobuf/Reader;->readGroup(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object p1

    .line 255
    goto/16 :goto_269

    .line 232
    :pswitch_1df
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readString()Ljava/lang/String;

    move-result-object p1

    .line 233
    goto/16 :goto_269

    .line 213
    :pswitch_1e5
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object p1

    .line 214
    goto/16 :goto_269

    .line 281
    :pswitch_1eb
    new-instance p6, Ljava/lang/IllegalStateException;

    const-string p7, "Shouldn\'t reach here."

    invoke-direct {p6, p7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p6

    .line 228
    :pswitch_1f3
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt64()J

    move-result-wide p6

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 229
    goto/16 :goto_269

    .line 225
    :pswitch_1fd
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSInt32()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 226
    goto :goto_269

    .line 222
    :pswitch_206
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed64()J

    move-result-wide p6

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 223
    goto :goto_269

    .line 219
    :pswitch_20f
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readSFixed32()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 220
    goto :goto_269

    .line 216
    :pswitch_218
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt32()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 217
    goto :goto_269

    .line 210
    :pswitch_221
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readBool()Z

    move-result p6

    invoke-static {p6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 211
    goto :goto_269

    .line 207
    :pswitch_22a
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed32()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 208
    goto :goto_269

    .line 204
    :pswitch_233
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFixed64()J

    move-result-wide p6

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 205
    goto :goto_269

    .line 201
    :pswitch_23c
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt32()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 202
    goto :goto_269

    .line 198
    :pswitch_245
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readUInt64()J

    move-result-wide p6

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 199
    goto :goto_269

    .line 195
    :pswitch_24e
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readInt64()J

    move-result-wide p6

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 196
    goto :goto_269

    .line 192
    :pswitch_257
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readFloat()F

    move-result p6

    invoke-static {p6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 193
    goto :goto_269

    .line 189
    :pswitch_260
    invoke-interface {p2}, Landroid/net/http/internal/com/google/protobuf/Reader;->readDouble()D

    move-result-wide p6

    invoke-static {p6, p7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 190
    nop

    .line 284
    :goto_269
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result p6

    if-eqz p6, :cond_275

    .line 285
    iget-object p6, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, p6, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_296

    .line 287
    :cond_275
    sget-object p6, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object p7

    invoke-virtual {p7}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result p7

    aget p6, p6, p7

    packed-switch p6, :pswitch_data_2e0

    goto :goto_291

    .line 291
    :pswitch_285
    iget-object p6, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, p6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object p6

    .line 292
    .restart local p6    # "oldValue":Ljava/lang/Object;
    if-eqz p6, :cond_291

    .line 293
    invoke-static {p6, p1}, Landroid/net/http/internal/com/google/protobuf/Internal;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 299
    .end local p6    # "oldValue":Ljava/lang/Object;
    :cond_291
    :goto_291
    iget-object p6, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p5, p6, p1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 302
    .end local p1    # "value":Ljava/lang/Object;
    :goto_296
    move-object p6, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p6, "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_297
    return-object p6

    :pswitch_data_298
    .packed-switch 0x1
        :pswitch_111
        :pswitch_103
        :pswitch_f5
        :pswitch_e7
        :pswitch_d9
        :pswitch_ca
        :pswitch_bb
        :pswitch_ac
        :pswitch_9d
        :pswitch_8e
        :pswitch_7f
        :pswitch_70
        :pswitch_61
        :pswitch_49
    .end packed-switch

    :pswitch_data_2b8
    .packed-switch 0x1
        :pswitch_260
        :pswitch_257
        :pswitch_24e
        :pswitch_245
        :pswitch_23c
        :pswitch_233
        :pswitch_22a
        :pswitch_221
        :pswitch_218
        :pswitch_20f
        :pswitch_206
        :pswitch_1fd
        :pswitch_1f3
        :pswitch_1eb
        :pswitch_1e5
        :pswitch_1df
        :pswitch_19e
        :pswitch_15d
    .end packed-switch

    :pswitch_data_2e0
    .packed-switch 0x11
        :pswitch_285
        :pswitch_285
    .end packed-switch
.end method

.method blacklist parseLengthPrefixedMessageSetItem(Landroid/net/http/internal/com/google/protobuf/Reader;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/FieldSet;)V
    .registers 8
    .param p1, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p2, "extensionObject"    # Ljava/lang/Object;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 528
    .local p4, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    .line 530
    .local v0, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    nop

    .line 531
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/Reader;->readMessage(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    .line 532
    .local v1, "value":Ljava/lang/Object;
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {p4, v2, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 533
    return-void
.end method

.method blacklist parseMessageSetItem(Landroid/net/http/internal/com/google/protobuf/ByteString;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/FieldSet;)V
    .registers 10
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionObject"    # Ljava/lang/Object;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 542
    .local p4, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    .line 545
    .local v0, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->newBuilderForType()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v1

    .line 547
    .local v1, "builder":Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->newCodedInput()Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v2

    .line 549
    .local v2, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-interface {v1, v2, p3}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 550
    iget-object v3, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v4

    invoke-virtual {p4, v3, v4}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 551
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 552
    return-void
.end method

.method blacklist serializeExtension(Landroid/net/http/internal/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V
    .registers 9
    .param p1, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Ljava/util/Map$Entry<",
            "**>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    .local p2, "extension":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<**>;"
    nop

    .line 315
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 316
    .local v0, "descriptor":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_1ae

    .line 317
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_31e

    goto/16 :goto_1ac

    .line 438
    :pswitch_1f
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 439
    .local v1, "data":Ljava/util/List;, "Ljava/util/List<*>;"
    if-eqz v1, :cond_1ac

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1ac

    .line 440
    nop

    .line 441
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v3

    .line 442
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 444
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v5

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v2

    .line 440
    invoke-static {v3, v4, p1, v2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    goto/16 :goto_1ac

    .line 426
    .end local v1    # "data":Ljava/util/List;, "Ljava/util/List<*>;"
    :pswitch_4d
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 427
    .restart local v1    # "data":Ljava/util/List;, "Ljava/util/List<*>;"
    if-eqz v1, :cond_79

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_79

    .line 428
    nop

    .line 429
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v3

    .line 430
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 432
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v5

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v2

    .line 428
    invoke-static {v3, v4, p1, v2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 435
    .end local v1    # "data":Ljava/util/List;, "Ljava/util/List<*>;"
    :cond_79
    goto/16 :goto_1ac

    .line 421
    :pswitch_7b
    nop

    .line 422
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 421
    invoke-static {v1, v2, p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 423
    goto/16 :goto_1ac

    .line 375
    :pswitch_8b
    nop

    .line 376
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 375
    invoke-static {v1, v2, p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 377
    goto/16 :goto_1ac

    .line 414
    :pswitch_9b
    nop

    .line 415
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 416
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 418
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 414
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 419
    goto/16 :goto_1ac

    .line 407
    :pswitch_af
    nop

    .line 408
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 409
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 411
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 407
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 412
    goto/16 :goto_1ac

    .line 400
    :pswitch_c3
    nop

    .line 401
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 402
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 404
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 400
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 405
    goto/16 :goto_1ac

    .line 393
    :pswitch_d7
    nop

    .line 394
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 395
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 397
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 393
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 398
    goto/16 :goto_1ac

    .line 386
    :pswitch_eb
    nop

    .line 387
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 388
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 390
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 386
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 391
    goto/16 :goto_1ac

    .line 379
    :pswitch_ff
    nop

    .line 380
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 381
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 383
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 379
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 384
    goto/16 :goto_1ac

    .line 368
    :pswitch_113
    nop

    .line 369
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 370
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 372
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 368
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 373
    goto/16 :goto_1ac

    .line 361
    :pswitch_127
    nop

    .line 362
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 363
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 365
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 361
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 366
    goto :goto_1ac

    .line 354
    :pswitch_13a
    nop

    .line 355
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 356
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 358
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 354
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 359
    goto :goto_1ac

    .line 347
    :pswitch_14d
    nop

    .line 348
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 349
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 351
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 347
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 352
    goto :goto_1ac

    .line 340
    :pswitch_160
    nop

    .line 341
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 342
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 344
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 340
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 345
    goto :goto_1ac

    .line 333
    :pswitch_173
    nop

    .line 334
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 335
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 337
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 333
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 338
    goto :goto_1ac

    .line 326
    :pswitch_186
    nop

    .line 327
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 328
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 330
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 326
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 331
    goto :goto_1ac

    .line 319
    :pswitch_199
    nop

    .line 320
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 321
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 323
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v3

    .line 319
    invoke-static {v1, v2, p1, v3}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V

    .line 324
    nop

    .line 447
    :cond_1ac
    :goto_1ac
    goto/16 :goto_31c

    .line 450
    :cond_1ae
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_346

    goto/16 :goto_31c

    .line 506
    :pswitch_1bf
    nop

    .line 507
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 508
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 509
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v3

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 506
    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    goto/16 :goto_31c

    .line 500
    :pswitch_1dd
    nop

    .line 501
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    .line 502
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 503
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v3

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v3

    .line 500
    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 504
    goto/16 :goto_31c

    .line 497
    :pswitch_1fb
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    .line 498
    goto/16 :goto_31c

    .line 476
    :pswitch_20a
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 477
    goto/16 :goto_31c

    .line 494
    :pswitch_219
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    .line 495
    goto/16 :goto_31c

    .line 491
    :pswitch_22c
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    .line 492
    goto/16 :goto_31c

    .line 488
    :pswitch_23f
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    .line 489
    goto/16 :goto_31c

    .line 485
    :pswitch_252
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    .line 486
    goto/16 :goto_31c

    .line 482
    :pswitch_265
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    .line 483
    goto/16 :goto_31c

    .line 479
    :pswitch_278
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    .line 480
    goto/16 :goto_31c

    .line 473
    :pswitch_28b
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    .line 474
    goto/16 :goto_31c

    .line 470
    :pswitch_29e
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    .line 471
    goto :goto_31c

    .line 467
    :pswitch_2b0
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    .line 468
    goto :goto_31c

    .line 464
    :pswitch_2c2
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    .line 465
    goto :goto_31c

    .line 461
    :pswitch_2d4
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    .line 462
    goto :goto_31c

    .line 458
    :pswitch_2e6
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    .line 459
    goto :goto_31c

    .line 455
    :pswitch_2f8
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    .line 456
    goto :goto_31c

    .line 452
    :pswitch_30a
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    .line 453
    nop

    .line 513
    :goto_31c
    return-void

    nop

    :pswitch_data_31e
    .packed-switch 0x1
        :pswitch_199
        :pswitch_186
        :pswitch_173
        :pswitch_160
        :pswitch_14d
        :pswitch_13a
        :pswitch_127
        :pswitch_113
        :pswitch_ff
        :pswitch_eb
        :pswitch_d7
        :pswitch_c3
        :pswitch_af
        :pswitch_9b
        :pswitch_8b
        :pswitch_7b
        :pswitch_4d
        :pswitch_1f
    .end packed-switch

    :pswitch_data_346
    .packed-switch 0x1
        :pswitch_30a
        :pswitch_2f8
        :pswitch_2e6
        :pswitch_2d4
        :pswitch_2c2
        :pswitch_2b0
        :pswitch_29e
        :pswitch_28b
        :pswitch_278
        :pswitch_265
        :pswitch_252
        :pswitch_23f
        :pswitch_22c
        :pswitch_219
        :pswitch_20a
        :pswitch_1fb
        :pswitch_1dd
        :pswitch_1bf
    .end packed-switch
.end method

.method blacklist setExtensions(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/FieldSet;)V
    .registers 4
    .param p1, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;)V"
        }
    .end annotation

    .line 32
    .local p2, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iput-object p2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 33
    return-void
.end method
