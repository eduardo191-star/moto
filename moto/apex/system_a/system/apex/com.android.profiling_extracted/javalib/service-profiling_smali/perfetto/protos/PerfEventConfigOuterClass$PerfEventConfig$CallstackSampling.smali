.class public final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

.field public static final KERNEL_FRAMES_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final SCOPE_FIELD_NUMBER:I = 0x1

.field public static final USER_FRAMES_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private kernelFrames_:Z

.field private scope_:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

.field private userFrames_:I


# direct methods
.method static bridge synthetic -$$Nest$msetScope(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->setScope(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1228
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-direct {v0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;-><init>()V

    .line 1231
    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    .line 1232
    const-class v1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 642
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;
    .registers 1

    .line 929
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;

    return-object v0
.end method

.method private setScope(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;)V
    .registers 2

    .line 683
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 684
    iput-object p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->scope_:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    .line 685
    iget p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 1175
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 1221
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1215
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1200
    :pswitch_19
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1202
    const-class p1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    monitor-enter p1

    .line 1203
    :try_start_20
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1205
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1208
    sput-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1210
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

    .line 1197
    :pswitch_35
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    return-object p0

    .line 1183
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "scope_"

    const-string p2, "kernelFrames_"

    const-string p3, "userFrames_"

    .line 1188
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v0

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1190
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1007\u0001\u0003\u100c\u0002"

    .line 1193
    sget-object p2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1180
    :pswitch_51
    new-instance p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;-><init>(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder-IA;)V

    return-object p0

    .line 1177
    :pswitch_57
    new-instance p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-direct {p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;-><init>()V

    return-object p0

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_57
        :pswitch_51
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
