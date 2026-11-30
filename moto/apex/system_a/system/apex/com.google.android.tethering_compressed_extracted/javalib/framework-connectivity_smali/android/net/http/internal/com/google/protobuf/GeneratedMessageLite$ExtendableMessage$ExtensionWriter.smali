.class public Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;
.super Ljava/lang/Object;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ExtensionWriter"
.end annotation


# instance fields
.field private final blacklist iter:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist messageSetWireFormat:Z

.field private blacklist next:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic blacklist this$0:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;


# direct methods
.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;Z)V
    .registers 4
    .param p1, "this$0"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;
    .param p2, "messageSetWireFormat"    # Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 960
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>.ExtensionWriter;"
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->this$0:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 956
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->this$0:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    iget-object v0, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->iter:Ljava/util/Iterator;

    .line 961
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->iter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 962
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->iter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    .line 964
    :cond_21
    iput-boolean p2, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->messageSetWireFormat:Z

    .line 965
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;ZLandroid/net/http/internal/com/google/protobuf/GeneratedMessageLite-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;Z)V

    return-void
.end method


# virtual methods
.method public blacklist writeUntil(ILandroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 6
    .param p1, "end"    # I
    .param p2, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 968
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<TMessageType;TBuilderType;>.ExtensionWriter;"
    nop

    :goto_1
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    if-eqz v0, :cond_5d

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v0

    if-ge v0, p1, :cond_5d

    .line 969
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 970
    .local v0, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->messageSetWireFormat:Z

    if-eqz v1, :cond_3d

    .line 971
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteJavaType()Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    move-result-object v1

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$JavaType;

    if-ne v1, v2, :cond_3d

    .line 972
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated()Z

    move-result v1

    if-nez v1, :cond_3d

    .line 973
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getNumber()I

    move-result v1

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-virtual {p2, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    goto :goto_46

    .line 975
    :cond_3d
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->writeField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 977
    :goto_46
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->iter:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_59

    .line 978
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->iter:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    goto :goto_5c

    .line 980
    :cond_59
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage$ExtensionWriter;->next:Ljava/util/Map$Entry;

    .line 982
    .end local v0    # "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;
    :goto_5c
    goto :goto_1

    .line 983
    :cond_5d
    return-void
.end method
