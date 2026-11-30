.class final Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;
.super Ljava/lang/Object;
.source "ManifestSchemaFactory.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/SchemaFactory;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;
    }
.end annotation


# static fields
.field private static final blacklist EMPTY_FACTORY:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;


# instance fields
.field private final blacklist messageInfoFactory:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 114
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory$1;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory$1;-><init>()V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 22
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->getDefaultMessageInfoFactory()Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;-><init>(Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;)V

    .line 23
    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;)V
    .registers 3
    .param p1, "messageInfoFactory"    # Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "messageInfoFactory"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->messageInfoFactory:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    .line 27
    return-void
.end method

.method private static blacklist allowExtensions(Landroid/net/http/internal/com/google/protobuf/MessageInfo;)Z
    .registers 3
    .param p0, "messageInfo"    # Landroid/net/http/internal/com/google/protobuf/MessageInfo;

    .line 72
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory$2;->$SwitchMap$com$google$protobuf$ProtoSyntax:[I

    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/MessageInfo;->getSyntax()Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_14

    .line 76
    const/4 v0, 0x1

    return v0

    .line 74
    :pswitch_11
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_11
    .end packed-switch
.end method

.method private static blacklist getDefaultMessageInfoFactory()Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;
    .registers 4

    .line 81
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    .line 82
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageInfoFactory;->getInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageInfoFactory;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->getDescriptorMessageInfoFactory()Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;-><init>([Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;)V

    .line 81
    return-object v0
.end method

.method private static blacklist getDescriptorMessageInfoFactory()Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;
    .registers 4

    .line 128
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    if-eqz v0, :cond_7

    .line 129
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    return-object v0

    .line 132
    :cond_7
    :try_start_7
    const-string v0, "com.google.protobuf.DescriptorMessageInfoFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 133
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1f} :catch_20

    return-object v1

    .line 134
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_20
    move-exception v0

    .line 135
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    return-object v1
.end method

.method private static blacklist newSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/MessageInfo;)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 11
    .param p1, "messageInfo"    # Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/MessageInfo;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;"
        }
    .end annotation

    .line 52
    .local p0, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->useLiteRuntime(Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    .line 53
    nop

    .line 56
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/NewInstanceSchemas;->lite()Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;

    move-result-object v4

    .line 57
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->lite()Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    move-result-object v5

    .line 58
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    move-result-object v6

    .line 59
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->allowExtensions(Landroid/net/http/internal/com/google/protobuf/MessageInfo;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->lite()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    move-result-object v1

    :cond_1e
    move-object v7, v1

    .line 60
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchemas;->lite()Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    move-result-object v8

    .line 53
    move-object v2, p0

    move-object v3, p1

    .end local p0    # "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .end local p1    # "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    .local v2, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local v3, "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/MessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    move-result-object p0

    move-object v0, v2

    move-object v1, v3

    .end local v2    # "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local v0, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    goto :goto_4f

    .line 61
    .end local v0    # "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .end local v3    # "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    .restart local p0    # "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .restart local p1    # "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    :cond_2c
    move-object v0, p0

    move-object v3, p1

    .line 64
    .end local p0    # "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .end local p1    # "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    .restart local v0    # "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .restart local v3    # "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/NewInstanceSchemas;->full()Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;

    move-result-object v2

    .line 65
    move-object p0, v1

    move-object v1, v3

    .end local v3    # "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    .local v1, "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->full()Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    move-result-object v3

    .line 66
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    move-result-object v4

    .line 67
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->allowExtensions(Landroid/net/http/internal/com/google/protobuf/MessageInfo;)Z

    move-result p1

    if-eqz p1, :cond_46

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->full()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    move-result-object p0

    :cond_46
    move-object v5, p0

    .line 68
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchemas;->full()Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;

    move-result-object v6

    .line 61
    invoke-static/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/MessageInfo;Landroid/net/http/internal/com/google/protobuf/NewInstanceSchema;Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;)Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    move-result-object p0

    .line 52
    :goto_4f
    return-object p0
.end method

.method private static blacklist useLiteRuntime(Ljava/lang/Class;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 140
    .local p0, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    if-nez v0, :cond_f

    const-class v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method


# virtual methods
.method public blacklist createSchema(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;"
        }
    .end annotation

    .line 31
    .local p1, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->requireGeneratedMessage(Ljava/lang/Class;)V

    .line 33
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->messageInfoFactory:Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/MessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/MessageInfo;

    move-result-object v0

    .line 36
    .local v0, "messageInfo":Landroid/net/http/internal/com/google/protobuf/MessageInfo;
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageInfo;->isMessageSetWireFormat()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 37
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->useLiteRuntime(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 39
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    move-result-object v1

    .line 40
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->lite()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    move-result-object v2

    .line 41
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageInfo;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    .line 38
    invoke-static {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/MessageSetSchema;->newSchema(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageSetSchema;

    move-result-object v1

    goto :goto_36

    .line 43
    :cond_26
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    move-result-object v1

    .line 44
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->full()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    move-result-object v2

    .line 45
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageInfo;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    .line 42
    invoke-static {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/MessageSetSchema;->newSchema(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageSetSchema;

    move-result-object v1

    .line 37
    :goto_36
    return-object v1

    .line 48
    :cond_37
    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;->newSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/MessageInfo;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    return-object v1
.end method
