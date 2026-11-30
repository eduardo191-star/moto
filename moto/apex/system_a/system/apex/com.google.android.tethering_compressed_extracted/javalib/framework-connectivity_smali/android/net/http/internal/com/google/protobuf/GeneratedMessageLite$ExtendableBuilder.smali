.class public abstract Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "GeneratedMessageLite.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessageOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ExtendableBuilder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MessageType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<",
        "TMessageType;TBuilderType;>;BuilderType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<",
        "TMessageType;TBuilderType;>;>",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "TMessageType;TBuilderType;>;",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessageOrBuilder<",
        "TMessageType;TBuilderType;>;"
    }
.end annotation


# direct methods
.method protected constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)V"
        }
    .end annotation

    .line 1012
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "TMessageType;"
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1013
    return-void
.end method

.method private blacklist ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;"
        }
    .end annotation

    .line 1030
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v0, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 1031
    .local v0, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isImmutable()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1032
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->clone()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 1033
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iput-object v0, v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 1035
    :cond_16
    return-object v0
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

    .line 1049
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;*>;"
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getContainingTypeDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    if-ne v0, v1, :cond_b

    .line 1055
    return-void

    .line 1051
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This extension is for a different message type.  Please make sure that you are not suppressing any generics type warnings."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final blacklist addExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;",
            "Ljava/util/List<",
            "TType;>;>;TType;)TBuilderType;"
        }
    .end annotation

    .line 1111
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;Ljava/util/List<TType;>;>;"
    .local p2, "value":Ljava/lang/Object;, "TType;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 1113
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;Ljava/util/List<TType;>;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 1114
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->copyOnWrite()V

    .line 1115
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 1116
    invoke-virtual {v0, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularToFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1117
    return-object p0
.end method

.method public final blacklist buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 1040
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->isMutable()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1041
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    return-object v0

    .line 1044
    :cond_f
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v0, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->makeImmutable()V

    .line 1045
    invoke-super {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    return-object v0
.end method

.method public bridge synthetic blacklist buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    .line 1005
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist buildPartial()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 1005
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    move-result-object v0

    return-object v0
.end method

.method public final blacklist clearExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;*>;)TBuilderType;"
        }
    .end annotation

    .line 1122
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;*>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 1124
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;*>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 1125
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->copyOnWrite()V

    .line 1126
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->clearField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)V

    .line 1127
    return-object p0
.end method

.method protected blacklist copyOnWriteInternal()V
    .registers 3

    .line 1023
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    invoke-super {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWriteInternal()V

    .line 1024
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v0, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->emptySet()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    if-eq v0, v1, :cond_1f

    .line 1025
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v1, v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->clone()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 1027
    :cond_1f
    return-void
.end method

.method public final blacklist getExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;TType;>;)TType;"
        }
    .end annotation

    .line 1073
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;TType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->getExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final blacklist getExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;I)Ljava/lang/Object;
    .registers 4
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

    .line 1080
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;Ljava/util/List<TType;>;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->getExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final blacklist getExtensionCount(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)I
    .registers 3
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

    .line 1067
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;Ljava/util/List<TType;>;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->getExtensionCount(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)I

    move-result v0

    return v0
.end method

.method public final blacklist hasExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;TType;>;)Z"
        }
    .end annotation

    .line 1060
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;TType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->hasExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Z

    move-result v0

    return v0
.end method

.method blacklist internalSetExtensionSet(Landroid/net/http/internal/com/google/protobuf/FieldSet;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            ">;)V"
        }
    .end annotation

    .line 1017
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->copyOnWrite()V

    .line 1018
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iput-object p1, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 1019
    return-void
.end method

.method public final blacklist setExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;ILjava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;
    .registers 8
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;",
            "Ljava/util/List<",
            "TType;>;>;ITType;)TBuilderType;"
        }
    .end annotation

    .line 1098
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;Ljava/util/List<TType;>;>;"
    .local p3, "value":Ljava/lang/Object;, "TType;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 1100
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;Ljava/util/List<TType;>;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 1101
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->copyOnWrite()V

    .line 1102
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 1104
    invoke-virtual {v0, p3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->singularToFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1103
    invoke-virtual {v1, v2, p2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;ILjava/lang/Object;)V

    .line 1105
    return-object p0
.end method

.method public final blacklist setExtension(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Type:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;TType;>;TType;)TBuilderType;"
        }
    .end annotation

    .line 1086
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<TMessageType;TBuilderType;>;"
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;TType;>;"
    .local p2, "value":Ljava/lang/Object;, "TType;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    .line 1088
    .local v0, "extensionLite":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<TMessageType;TType;>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->verifyExtensionContainingType(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 1089
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->copyOnWrite()V

    .line 1090
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 1091
    invoke-virtual {v0, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->toFieldSetType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1092
    return-object p0
.end method
