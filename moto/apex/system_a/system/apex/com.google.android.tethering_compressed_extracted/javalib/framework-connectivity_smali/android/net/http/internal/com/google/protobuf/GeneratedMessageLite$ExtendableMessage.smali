.class public abstract Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "GeneratedMessageLite.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessageOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ExtendableMessage"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MessageType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<",
        "TMessageType;TBuilderType;>;BuilderType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<",
        "TMessageType;TBuilderType;>;>",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "TMessageType;TBuilderType;>;",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessageOrBuilder<",
        "TMessageType;TBuilderType;>;"
    }
.end annotation


# instance fields
.field protected blacklist extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 590
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 597
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->emptySet()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    return-void
.end method

.method private blacklist eagerlyMergeMessageSetExtension(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;I)V
    .registers 11
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p4, "typeId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 852
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p2, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    move v5, p4

    .line 853
    .local v5, "fieldNumber":I
    const/4 v0, 0x2

    invoke-static {p4, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v4

    .line 855
    .local v4, "tag":I
    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v2, p3

    .end local p1    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .end local p2    # "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .local v1, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .local v2, "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .local v3, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->parseExtension(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;II)Z

    move-result p1

    .line 856
    .local p1, "unused":Z
    return-void
.end method

.method private blacklist mergeMessageSetExtensionFromBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V
    .registers 10
    .param p1, "rawBytes"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "**>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 863
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p3, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    const/4 v0, 0x0

    .line 864
    .local v0, "subBuilder":Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v2, p3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 865
    .local v1, "existingValue":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    if-eqz v1, :cond_11

    .line 866
    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    .line 868
    :cond_11
    if-nez v0, :cond_1b

    .line 869
    invoke-virtual {p3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v2

    invoke-interface {v2}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->newBuilderForType()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    .line 871
    :cond_1b
    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 872
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v2

    .line 874
    .local v2, "value":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v3

    iget-object v4, p3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 875
    invoke-virtual {p3, v2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularToFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 876
    return-void
.end method

.method private blacklist mergeMessageSetExtensionFromCodedStream(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 9
    .param p2, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType2::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(TMessageType2;",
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

    .line 795
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType2;"
    const/4 v0, 0x0

    .line 796
    .local v0, "typeId":I
    const/4 v1, 0x0

    .line 797
    .local v1, "rawBytes":Landroid/net/http/internal/com/google/protobuf/ByteString;
    const/4 v2, 0x0

    .line 802
    .local v2, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    :goto_3
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v3

    .line 803
    .local v3, "tag":I
    if-nez v3, :cond_a

    .line 804
    goto :goto_32

    .line 807
    :cond_a
    sget v4, Landroid/net/http/internal/com/google/protobuf/WireFormat;->MESSAGE_SET_TYPE_ID_TAG:I

    if-ne v3, v4, :cond_19

    .line 808
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 809
    if-eqz v0, :cond_47

    .line 810
    invoke-virtual {p3, p1, v0}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v2

    goto :goto_47

    .line 813
    :cond_19
    sget v4, Landroid/net/http/internal/com/google/protobuf/WireFormat;->MESSAGE_SET_MESSAGE_TAG:I

    if-ne v3, v4, :cond_2b

    .line 814
    if-eqz v0, :cond_26

    .line 815
    if-eqz v2, :cond_26

    .line 818
    invoke-direct {p0, p2, v2, p3, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->eagerlyMergeMessageSetExtension(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;I)V

    .line 819
    const/4 v1, 0x0

    .line 820
    goto :goto_3

    .line 824
    :cond_26
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    goto :goto_47

    .line 827
    :cond_2b
    invoke-virtual {p2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result v4

    if-nez v4, :cond_47

    .line 828
    nop

    .line 832
    .end local v3    # "tag":I
    :goto_32
    sget v3, Landroid/net/http/internal/com/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_END_TAG:I

    invoke-virtual {p2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 835
    if-eqz v1, :cond_46

    if-eqz v0, :cond_46

    .line 836
    if-eqz v2, :cond_41

    .line 837
    invoke-direct {p0, v1, p3, v2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->mergeMessageSetExtensionFromBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    goto :goto_46

    .line 839
    :cond_41
    if-eqz v1, :cond_46

    .line 840
    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->mergeLengthDelimitedField(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 844
    :cond_46
    :goto_46
    return-void

    .line 831
    :cond_47
    :goto_47
    goto :goto_3
.end method

.method private blacklist parseExtension(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;II)Z
    .registers 23
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p4, "tag"    # I
    .param p5, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "**>;II)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 637
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p3, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-static/range {p4 .. p4}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v4

    .line 638
    .local v4, "wireType":I
    const/4 v5, 0x0

    .line 639
    .local v5, "unknown":Z
    const/4 v6, 0x0

    .line 640
    .local v6, "packed":Z
    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez v3, :cond_14

    .line 641
    const/4 v5, 0x1

    goto :goto_41

    .line 642
    :cond_14
    iget-object v9, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 644
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v9

    .line 643
    invoke-static {v9, v7}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getWireFormatForFieldType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)I

    move-result v9

    if-ne v4, v9, :cond_22

    .line 645
    const/4 v6, 0x0

    goto :goto_41

    .line 646
    :cond_22
    iget-object v9, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    iget-boolean v9, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated:Z

    if-eqz v9, :cond_40

    iget-object v9, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    iget-object v9, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->type:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 647
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->isPackable()Z

    move-result v9

    if-eqz v9, :cond_40

    iget-object v9, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 650
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v9

    .line 649
    invoke-static {v9, v8}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getWireFormatForFieldType(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)I

    move-result v9

    if-ne v4, v9, :cond_40

    .line 651
    const/4 v6, 0x1

    goto :goto_41

    .line 653
    :cond_40
    const/4 v5, 0x1

    .line 656
    :goto_41
    if-eqz v5, :cond_4a

    .line 657
    move/from16 v9, p4

    invoke-virtual {v0, v9, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->parseUnknownField(ILandroid/net/http/internal/com/google/protobuf/CodedInputStream;)Z

    move-result v7

    return v7

    .line 661
    :cond_4a
    move/from16 v9, p4

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v10

    .line 663
    .local v10, "unused":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    if-eqz v6, :cond_af

    .line 664
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readRawVarint32()I

    move-result v11

    .line 665
    .local v11, "length":I
    invoke-virtual {v1, v11}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->pushLimit(I)I

    move-result v12

    .line 666
    .local v12, "limit":I
    iget-object v13, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v13}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v13

    sget-object v14, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    if-ne v13, v14, :cond_8e

    .line 667
    :goto_64
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->getBytesUntilLimit()I

    move-result v7

    if-lez v7, :cond_8b

    .line 668
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v7

    .line 669
    .local v7, "rawValue":I
    iget-object v13, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v13}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getEnumType()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    move-result-object v13

    invoke-interface {v13, v7}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    move-result-object v13

    .line 670
    .local v13, "value":Ljava/lang/Object;
    if-nez v13, :cond_7b

    .line 673
    return v8

    .line 675
    :cond_7b
    iget-object v14, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v15, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 676
    move/from16 v16, v8

    invoke-virtual {v3, v13}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularToFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 675
    invoke-virtual {v14, v15, v8}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 677
    .end local v7    # "rawValue":I
    .end local v13    # "value":Ljava/lang/Object;
    move/from16 v8, v16

    goto :goto_64

    .line 667
    :cond_8b
    move/from16 v16, v8

    goto :goto_a8

    .line 666
    :cond_8e
    move/from16 v16, v8

    .line 679
    :goto_90
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->getBytesUntilLimit()I

    move-result v8

    if-lez v8, :cond_a8

    .line 680
    iget-object v8, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 682
    invoke-virtual {v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v8

    .line 681
    invoke-static {v1, v8, v7}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->readPrimitiveField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)Ljava/lang/Object;

    move-result-object v8

    .line 683
    .local v8, "value":Ljava/lang/Object;
    iget-object v13, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v14, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v13, v14, v8}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 684
    .end local v8    # "value":Ljava/lang/Object;
    goto :goto_90

    .line 686
    :cond_a8
    :goto_a8
    invoke-virtual {v1, v12}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->popLimit(I)V

    .line 687
    .end local v11    # "length":I
    .end local v12    # "limit":I
    move/from16 v11, p5

    goto/16 :goto_144

    .line 689
    :cond_af
    move/from16 v16, v8

    sget-object v8, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$1;->$SwitchMap$com$google$protobuf$WireFormat$JavaType:[I

    iget-object v11, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v11}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v11

    invoke-virtual {v11}, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->ordinal()I

    move-result v11

    aget v8, v8, v11

    packed-switch v8, :pswitch_data_146

    .line 721
    move/from16 v11, p5

    iget-object v8, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 723
    invoke-virtual {v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v8

    .line 722
    invoke-static {v1, v8, v7}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->readPrimitiveField(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Z)Ljava/lang/Object;

    move-result-object v8

    .restart local v8    # "value":Ljava/lang/Object;
    goto :goto_127

    .line 711
    .end local v8    # "value":Ljava/lang/Object;
    :pswitch_cf
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v7

    .line 712
    .restart local v7    # "rawValue":I
    iget-object v8, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getEnumType()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    move-result-object v8

    invoke-interface {v8, v7}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    move-result-object v8

    .line 715
    .restart local v8    # "value":Ljava/lang/Object;
    if-nez v8, :cond_e5

    .line 716
    move/from16 v11, p5

    invoke-virtual {v0, v11, v7}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->mergeVarintField(II)V

    .line 717
    return v16

    .line 715
    :cond_e5
    move/from16 v11, p5

    goto :goto_127

    .line 692
    .end local v7    # "rawValue":I
    .end local v8    # "value":Ljava/lang/Object;
    :pswitch_e8
    move/from16 v11, p5

    const/4 v7, 0x0

    .line 693
    .local v7, "subBuilder":Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    iget-object v8, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated()Z

    move-result v8

    if-nez v8, :cond_103

    .line 694
    iget-object v8, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v12, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v8, v12}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 695
    .local v8, "existingValue":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    if-eqz v8, :cond_103

    .line 696
    invoke-interface {v8}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v7

    .line 699
    .end local v8    # "existingValue":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :cond_103
    if-nez v7, :cond_10d

    .line 700
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v8

    invoke-interface {v8}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->newBuilderForType()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v7

    .line 702
    :cond_10d
    iget-object v8, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v8

    sget-object v12, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->GROUP:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    if-ne v8, v12, :cond_11f

    .line 703
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getNumber()I

    move-result v8

    invoke-virtual {v1, v8, v7, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    goto :goto_122

    .line 705
    :cond_11f
    invoke-virtual {v1, v7, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 707
    :goto_122
    invoke-interface {v7}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v8

    .line 708
    .local v8, "value":Ljava/lang/Object;
    nop

    .line 727
    .end local v7    # "subBuilder":Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    :goto_127
    iget-object v7, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v7}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated()Z

    move-result v7

    .line 731
    iget-object v12, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 727
    if-eqz v7, :cond_13b

    .line 728
    iget-object v7, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 729
    invoke-virtual {v3, v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularToFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 728
    invoke-virtual {v12, v7, v13}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_144

    .line 731
    :cond_13b
    iget-object v7, v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v3, v8}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularToFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v7, v13}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 734
    .end local v8    # "value":Ljava/lang/Object;
    :goto_144
    return v16

    nop

    :pswitch_data_146
    .packed-switch 0x1
        :pswitch_e8
        :pswitch_cf
    .end packed-switch
.end method

.method private blacklist verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "TMessageType;*>;)V"
        }
    .end annotation

    .line 887
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;*>;"
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getContainingTypeDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    if-ne v0, v1, :cond_b

    .line 893
    return-void

    .line 889
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This extension is for a different message type.  Please make sure that you are not suppressing any generics type warnings."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method blacklist ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;"
        }
    .end annotation

    .line 880
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 881
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->clone()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 883
    :cond_10
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    return-object v0
.end method

.method protected blacklist extensionsAreInitialized()Z
    .registers 2

    .line 944
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isInitialized()Z

    move-result v0

    return v0
.end method

.method protected blacklist extensionsSerializedSize()I
    .registers 2

    .line 996
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getSerializedSize()I

    move-result v0

    return v0
.end method

.method protected blacklist extensionsSerializedSizeAsMessageSet()I
    .registers 2

    .line 1000
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getMessageSetSerializedSize()I

    move-result v0

    return v0
.end method

.method public final blacklist getExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;TType;>;)TType;"
        }
    .end annotation

    .line 918
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;TType;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 920
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;TType;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 921
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v1

    .line 922
    .local v1, "value":Ljava/lang/Object;
    if-nez v1, :cond_14

    .line 923
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->defaultValue:Ljava/lang/Object;

    return-object v2

    .line 925
    :cond_14
    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->fromFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public final blacklist getExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;I)Ljava/lang/Object;
    .registers 6
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;",
            "Ljava/util/List<",
            "TType;>;>;I)TType;"
        }
    .end annotation

    .line 934
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;Ljava/util/List<TType;>;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 936
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;Ljava/util/List<TType;>;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 937
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 939
    invoke-virtual {v1, v2, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;I)Ljava/lang/Object;

    move-result-object v1

    .line 938
    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularFromFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 937
    return-object v1
.end method

.method public final blacklist getExtensionCount(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;",
            "Ljava/util/List<",
            "TType;>;>;)I"
        }
    .end annotation

    .line 908
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;Ljava/util/List<TType;>;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 910
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;Ljava/util/List<TType;>;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 911
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getRepeatedFieldCount(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)I

    move-result v1

    return v1
.end method

.method public final blacklist hasExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;TType;>;)Z"
        }
    .end annotation

    .line 898
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;TType;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 900
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;TType;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 901
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->hasField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Z

    move-result v1

    return v1
.end method

.method protected final blacklist mergeExtensionFields(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)V"
        }
    .end annotation

    .line 601
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "other":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "TMessageType;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 602
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->clone()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 604
    :cond_10
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/FieldSet;)V

    .line 605
    return-void
.end method

.method protected blacklist newExtensionWriter()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<",
            "TMessageType;TBuilderType;>.ExtensionWriter;"
        }
    .end annotation

    .line 987
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;ZLandroid/net/http/internal/com/google/protobuf/GeneratedMessageLite-IA;)V

    return-object v0
.end method

.method protected blacklist newMessageSetExtensionWriter()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<",
            "TMessageType;TBuilderType;>.ExtensionWriter;"
        }
    .end annotation

    .line 991
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;ZLandroid/net/http/internal/com/google/protobuf/GeneratedMessageLite-IA;)V

    return-object v0
.end method

.method protected blacklist parseUnknownField(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;I)Z
    .registers 11
    .param p2, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p4, "tag"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType2::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(TMessageType2;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "I)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 620
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType2;"
    invoke-static {p4}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v5

    .line 624
    .local v5, "fieldNumber":I
    nop

    .line 625
    invoke-virtual {p3, p1, v5}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v3

    .line 627
    .local v3, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType2;*>;"
    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move v4, p4

    .end local p2    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .end local p4    # "tag":I
    .local v1, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .local v2, "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .local v4, "tag":I
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->parseExtension(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;II)Z

    move-result p2

    return p2
.end method

.method protected blacklist parseUnknownFieldAsMessageSet(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;I)Z
    .registers 7
    .param p2, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p4, "tag"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType2::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(TMessageType2;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            "I)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 751
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>;"
    .local p1, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType2;"
    sget v0, Landroid/net/http/internal/com/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_TAG:I

    if-ne p4, v0, :cond_9

    .line 752
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->mergeMessageSetExtensionFromCodedStream(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 753
    const/4 v0, 0x1

    return v0

    .line 758
    :cond_9
    invoke-static {p4}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    .line 759
    .local v0, "wireType":I
    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    .line 760
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->parseUnknownField(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v1

    return v1

    .line 763
    :cond_15
    invoke-virtual {p2, p4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result v1

    return v1
.end method
