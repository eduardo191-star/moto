.class public final Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "FtraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

.field public static final ENABLED_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private enabled_:Z


# direct methods
.method static bridge synthetic -$$Nest$msetEnabled(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->setEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1229
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    invoke-direct {v0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;-><init>()V

    .line 1232
    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    .line 1233
    const-class v1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 935
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;
    .registers 1

    .line 1079
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;

    return-object v0
.end method

.method private setEnabled(Z)V
    .registers 3

    .line 985
    iget v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->bitField0_:I

    .line 986
    iput-boolean p1, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->enabled_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1180
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 1222
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1216
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1201
    :pswitch_19
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1203
    const-class p1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    monitor-enter p1

    .line 1204
    :try_start_20
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1206
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1209
    sput-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1211
    :cond_30
    :goto_30
    monitor-exit p1

    goto :goto_34

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    :goto_34
    return-object p0

    .line 1198
    :pswitch_35
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    return-object p0

    .line 1188
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "enabled_"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1192
    const-string p1, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u1007\u0000"

    .line 1194
    sget-object p2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1185
    :pswitch_49
    new-instance p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;-><init>(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder-IA;)V

    return-object p0

    .line 1182
    :pswitch_4f
    new-instance p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    invoke-direct {p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_49
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
