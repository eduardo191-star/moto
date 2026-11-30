.class final Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;
.super Ljava/lang/Object;
.source "ManifestSchemaFactory.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/SchemaFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;
    }
.end annotation


# static fields
.field private static final EMPTY_FACTORY:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;


# instance fields
.field private final messageInfoFactory:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 114
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$1;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$1;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->getDefaultMessageInfoFactory()Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "messageInfoFactory"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    return-void
.end method

.method private static allowExtensions(Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;)Z
    .registers 2

    .line 72
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$2;->$SwitchMap$com$google$protobuf$ProtoSyntax:[I

    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;->getSyntax()Lcom/android/permission/jarjar/com/google/protobuf/ProtoSyntax;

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

.method private static getDefaultMessageInfoFactory()Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;
    .registers 5

    .line 81
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;

    .line 82
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageInfoFactory;->getInstance()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageInfoFactory;

    move-result-object v1

    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->getDescriptorMessageInfoFactory()Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    invoke-direct {v0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;-><init>([Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;)V

    return-object v0
.end method

.method private static getDescriptorMessageInfoFactory()Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;
    .registers 3

    .line 128
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->assumeLiteRuntime:Z

    if-eqz v0, :cond_7

    .line 129
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    return-object v0

    .line 132
    :cond_7
    :try_start_7
    const-string v0, "com.android.permission.jarjar.com.google.protobuf.DescriptorMessageInfoFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 133
    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1d} :catch_1e

    return-object v0

    .line 135
    :catch_1e
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    return-object v0
.end method

.method private static newSchema(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;)Lcom/android/permission/jarjar/com/google/protobuf/Schema;
    .registers 11

    .line 52
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->useLiteRuntime(Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    .line 56
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchemas;->lite()Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;

    move-result-object v4

    .line 57
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchemas;->lite()Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;

    move-result-object v5

    .line 58
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-result-object v6

    .line 59
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->allowExtensions(Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchemas;->lite()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    move-result-object v1

    :cond_1d
    move-object v7, v1

    .line 60
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchemas;->lite()Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    move-result-object v8

    move-object v2, p0

    move-object v3, p1

    .line 53
    invoke-static/range {v2 .. v8}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;

    move-result-object p0

    return-object p0

    :cond_29
    move-object v0, p0

    move-object v3, p1

    .line 64
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchemas;->full()Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;

    move-result-object v2

    move-object p0, v1

    move-object v1, v3

    .line 65
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchemas;->full()Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;

    move-result-object v3

    .line 66
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-result-object v4

    .line 67
    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->allowExtensions(Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;)Z

    move-result p1

    if-eqz p1, :cond_43

    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchemas;->full()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    move-result-object p0

    :cond_43
    move-object v5, p0

    .line 68
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchemas;->full()Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;

    move-result-object v6

    .line 61
    invoke-static/range {v0 .. v6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->newSchema(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;Lcom/android/permission/jarjar/com/google/protobuf/NewInstanceSchema;Lcom/android/permission/jarjar/com/google/protobuf/ListFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;

    move-result-object p0

    return-object p0
.end method

.method private static useLiteRuntime(Ljava/lang/Class;)Z
    .registers 2

    .line 140
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->assumeLiteRuntime:Z

    if-nez v0, :cond_f

    const-class v0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public createSchema(Ljava/lang/Class;)Lcom/android/permission/jarjar/com/google/protobuf/Schema;
    .registers 3

    .line 31
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->requireGeneratedMessage(Ljava/lang/Class;)V

    .line 33
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->messageInfoFactory:Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    invoke-interface {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;

    move-result-object p0

    .line 36
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;->isMessageSetWireFormat()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 37
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->useLiteRuntime(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 39
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->unknownFieldSetLiteSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-result-object p1

    .line 40
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchemas;->lite()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    move-result-object v0

    .line 41
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;->getDefaultInstance()Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    .line 38
    invoke-static {p1, v0, p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->newSchema(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;

    move-result-object p0

    return-object p0

    .line 43
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->unknownFieldSetFullSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-result-object p1

    .line 44
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchemas;->full()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    move-result-object v0

    .line 45
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;->getDefaultInstance()Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    .line 42
    invoke-static {p1, v0, p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->newSchema(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;

    move-result-object p0

    return-object p0

    .line 48
    :cond_37
    invoke-static {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;->newSchema(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;)Lcom/android/permission/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    return-object p0
.end method
