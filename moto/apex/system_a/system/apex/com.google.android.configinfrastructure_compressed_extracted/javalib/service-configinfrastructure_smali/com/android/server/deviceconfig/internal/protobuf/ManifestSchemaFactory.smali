.class final Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;
.super Ljava/lang/Object;
.source "ManifestSchemaFactory.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/SchemaFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;
    }
.end annotation


# static fields
.field private static final EMPTY_FACTORY:Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;


# instance fields
.field private final messageInfoFactory:Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 134
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory$1;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory$1;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->getDefaultMessageInfoFactory()Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "messageInfoFactory"

    invoke-static {p1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    return-void
.end method

.method private static allowExtensions(Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;)Z
    .registers 2

    .line 92
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory$2;->$SwitchMap$com$google$protobuf$ProtoSyntax:[I

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;->getSyntax()Lcom/android/server/deviceconfig/internal/protobuf/ProtoSyntax;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    return v0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static getDefaultMessageInfoFactory()Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;
    .registers 5

    .line 101
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 102
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageInfoFactory;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageInfoFactory;

    move-result-object v1

    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->getDescriptorMessageInfoFactory()Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    invoke-direct {v0, v3}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;-><init>([Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;)V

    return-object v0
.end method

.method private static getDescriptorMessageInfoFactory()Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;
    .registers 3

    .line 149
    :try_start_0
    const-string v0, "com.android.server.deviceconfig.internal.protobuf.DescriptorMessageInfoFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 150
    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    return-object v0

    .line 152
    :catch_17
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    return-object v0
.end method

.method private static newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;
    .registers 10

    .line 53
    const-class v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 54
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->allowExtensions(Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 58
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->lite()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    move-result-object v3

    .line 59
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;->lite()Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    move-result-object v4

    .line 60
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object v5

    .line 61
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->lite()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    move-result-object v6

    .line 62
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchemas;->lite()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    move-result-object v7

    move-object v1, p0

    move-object v2, p1

    .line 55
    invoke-static/range {v1 .. v7}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    :cond_29
    move-object v0, p0

    move-object v1, p1

    .line 66
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->lite()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    move-result-object v2

    .line 67
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;->lite()Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    move-result-object v3

    .line 68
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object v4

    const/4 v5, 0x0

    .line 70
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchemas;->lite()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    move-result-object v6

    .line 63
    invoke-static/range {v0 .. v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    :cond_41
    move-object v0, p0

    move-object v1, p1

    .line 72
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->allowExtensions(Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;)Z

    move-result p0

    if-eqz p0, :cond_62

    .line 76
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->full()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    move-result-object v2

    .line 77
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;->full()Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    move-result-object v3

    .line 78
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object v4

    .line 79
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->full()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    move-result-object v5

    .line 80
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchemas;->full()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    move-result-object v6

    .line 73
    invoke-static/range {v0 .. v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    .line 84
    :cond_62
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->full()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    move-result-object v2

    .line 85
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;->full()Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;

    move-result-object v3

    .line 86
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object v4

    const/4 v5, 0x0

    .line 88
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchemas;->full()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;

    move-result-object v6

    .line 81
    invoke-static/range {v0 .. v6}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;Lcom/android/server/deviceconfig/internal/protobuf/ListFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSchema;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createSchema(Ljava/lang/Class;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;
    .registers 3

    .line 31
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->requireGeneratedMessage(Ljava/lang/Class;)V

    .line 33
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;

    invoke-interface {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;

    move-result-object p0

    .line 36
    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;->isMessageSetWireFormat()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 37
    const-class v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_28

    .line 39
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object p1

    .line 40
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->lite()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    move-result-object v0

    .line 41
    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    move-result-object p0

    .line 38
    invoke-static {p1, v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSetSchema;->newSchema(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSetSchema;

    move-result-object p0

    return-object p0

    .line 44
    :cond_28
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;

    move-result-object p1

    .line 45
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->full()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    move-result-object v0

    .line 46
    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    move-result-object p0

    .line 43
    invoke-static {p1, v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageSetSchema;->newSchema(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSchema;Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/MessageSetSchema;

    move-result-object p0

    return-object p0

    .line 49
    :cond_39
    invoke-static {p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ManifestSchemaFactory;->newSchema(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/MessageInfo;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object p0

    return-object p0
.end method
