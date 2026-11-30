.class public final Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;
.super Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag$Builder;
    }
.end annotation


# static fields
.field public static final BUG_FIELD_NUMBER:I = 0x5

.field public static final CONTAINER_FIELD_NUMBER:I = 0xb

.field private static final DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

.field public static final DESCRIPTION_FIELD_NUMBER:I = 0x4

.field public static final IS_EXPORTED_FIELD_NUMBER:I = 0xa

.field public static final IS_FIXED_READ_ONLY_FIELD_NUMBER:I = 0x9

.field public static final METADATA_FIELD_NUMBER:I = 0xc

.field public static final NAMESPACE_FIELD_NUMBER:I = 0x3

.field public static final NAME_FIELD_NUMBER:I = 0x2

.field public static final PACKAGE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PERMISSION_FIELD_NUMBER:I = 0x7

.field public static final STATE_FIELD_NUMBER:I = 0x6

.field public static final TRACE_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private bug_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private container_:Ljava/lang/String;

.field private description_:Ljava/lang/String;

.field private isExported_:Z

.field private isFixedReadOnly_:Z

.field private metadata_:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;

.field private name_:Ljava/lang/String;

.field private namespace_:Ljava/lang/String;

.field private package_:Ljava/lang/String;

.field private permission_:I

.field private state_:I

.field private trace_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 7239
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;-><init>()V

    .line 7242
    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    .line 7243
    const-class v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    invoke-static {v1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 5245
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;-><init>()V

    .line 5246
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->package_:Ljava/lang/String;

    .line 5247
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->name_:Ljava/lang/String;

    .line 5248
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->namespace_:Ljava/lang/String;

    .line 5249
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->description_:Ljava/lang/String;

    .line 5250
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->bug_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    const/4 v1, 0x1

    .line 5251
    iput v1, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->state_:I

    .line 5252
    iput v1, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->permission_:I

    .line 5253
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->trace_:Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;

    .line 5254
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->container_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22

    .line 7174
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_76

    .line 7232
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 7226
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 7211
    :pswitch_19
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez v0, :cond_34

    .line 7213
    const-class v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    monitor-enter v1

    .line 7214
    :try_start_20
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    if-nez v0, :cond_30

    .line 7216
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    invoke-direct {v0, v2}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V

    .line 7219
    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->PARSER:Lcom/android/server/deviceconfig/internal/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 7221
    :cond_30
    :goto_30
    monitor-exit v1

    return-object v0

    :goto_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw v0

    :cond_34
    return-object v0

    .line 7208
    :pswitch_35
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    return-object v0

    .line 7182
    :pswitch_38
    const-string v2, "bitField0_"

    const-string v3, "package_"

    const-string v4, "name_"

    const-string v5, "namespace_"

    const-string v6, "description_"

    const-string v7, "bug_"

    const-string v8, "state_"

    .line 7190
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state;->internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v9

    const-string v10, "permission_"

    .line 7192
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    move-result-object v11

    const-string v12, "trace_"

    const-class v13, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$tracepoint;

    const-string v14, "isFixedReadOnly_"

    const-string v15, "isExported_"

    const-string v16, "container_"

    const-string v17, "metadata_"

    filled-new-array/range {v2 .. v17}, [Ljava/lang/Object;

    move-result-object v0

    .line 7200
    const-string v1, "\u0001\u000c\u0000\u0001\u0001\u000c\u000c\u0000\u0002\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\u1008\u0002\u0004\u1008\u0003\u0005\u001a\u0006\u180c\u0004\u0007\u180c\u0005\u0008\u001b\t\u1007\u0006\n\u1007\u0007\u000b\u1008\u0008\u000c\u1009\t"

    .line 7204
    sget-object v2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    invoke-static {v2, v1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 7179
    :pswitch_69
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag$Builder;

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag$Builder;-><init>(Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig-IA;)V

    return-object v0

    .line 7176
    :pswitch_6f
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;-><init>()V

    return-object v0

    nop

    :pswitch_data_76
    .packed-switch 0x1
        :pswitch_6f
        :pswitch_69
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 5368
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->name_:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 5453
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->namespace_:Ljava/lang/String;

    return-object p0
.end method
