.class public final Lperfetto/protos/SystemInfo$SystemInfoConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "SystemInfo.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/SystemInfo$SystemInfoConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/SystemInfo$SystemInfoConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/SystemInfo$SystemInfoConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SystemInfo$SystemInfoConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 190
    new-instance v0, Lperfetto/protos/SystemInfo$SystemInfoConfig;

    invoke-direct {v0}, Lperfetto/protos/SystemInfo$SystemInfoConfig;-><init>()V

    .line 193
    sput-object v0, Lperfetto/protos/SystemInfo$SystemInfoConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SystemInfo$SystemInfoConfig;

    .line 194
    const-class v1, Lperfetto/protos/SystemInfo$SystemInfoConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 145
    sget-object p0, Lperfetto/protos/SystemInfo$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_4e

    .line 183
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 177
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 162
    :pswitch_19
    sget-object p0, Lperfetto/protos/SystemInfo$SystemInfoConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 164
    const-class p1, Lperfetto/protos/SystemInfo$SystemInfoConfig;

    monitor-enter p1

    .line 165
    :try_start_20
    sget-object p0, Lperfetto/protos/SystemInfo$SystemInfoConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 167
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/SystemInfo$SystemInfoConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SystemInfo$SystemInfoConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 170
    sput-object p0, Lperfetto/protos/SystemInfo$SystemInfoConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 172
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

    .line 159
    :pswitch_35
    sget-object p0, Lperfetto/protos/SystemInfo$SystemInfoConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SystemInfo$SystemInfoConfig;

    return-object p0

    .line 153
    :pswitch_38
    const-string p0, "\u0001\u0000"

    .line 155
    sget-object p2, Lperfetto/protos/SystemInfo$SystemInfoConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SystemInfo$SystemInfoConfig;

    invoke-static {p2, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 150
    :pswitch_41
    new-instance p0, Lperfetto/protos/SystemInfo$SystemInfoConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/SystemInfo$SystemInfoConfig$Builder;-><init>(Lperfetto/protos/SystemInfo$SystemInfoConfig$Builder-IA;)V

    return-object p0

    .line 147
    :pswitch_47
    new-instance p0, Lperfetto/protos/SystemInfo$SystemInfoConfig;

    invoke-direct {p0}, Lperfetto/protos/SystemInfo$SystemInfoConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_4e
    .packed-switch 0x1
        :pswitch_47
        :pswitch_41
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
