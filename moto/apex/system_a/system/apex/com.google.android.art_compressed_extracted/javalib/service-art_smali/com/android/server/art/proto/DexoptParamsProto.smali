.class public final Lcom/android/server/art/proto/DexoptParamsProto;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "DexoptParamsProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/DexoptParamsProto$Builder;
    }
.end annotation


# static fields
.field public static final COMPILER_FILTER_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

.field public static final FLAGS_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PRIORITY_CLASS_FIELD_NUMBER:I = 0x3

.field public static final REASON_FIELD_NUMBER:I = 0x4


# instance fields
.field private bitField0_:I

.field private compilerFilter_:Ljava/lang/String;

.field private flags_:I

.field private priorityClass_:I

.field private reason_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$msetCompilerFilter(Lcom/android/server/art/proto/DexoptParamsProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->setCompilerFilter(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFlags(Lcom/android/server/art/proto/DexoptParamsProto;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->setFlags(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPriorityClass(Lcom/android/server/art/proto/DexoptParamsProto;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->setPriorityClass(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetReason(Lcom/android/server/art/proto/DexoptParamsProto;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->setReason(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/DexoptParamsProto;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 713
    new-instance v0, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-direct {v0}, Lcom/android/server/art/proto/DexoptParamsProto;-><init>()V

    .line 716
    sput-object v0, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    .line 717
    const-class v1, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->compilerFilter_:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->reason_:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/DexoptParamsProto;
    .registers 1

    .line 722
    sget-object v0, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/DexoptParamsProto$Builder;
    .registers 1

    .line 361
    sget-object v0, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    return-object v0
.end method

.method private setCompilerFilter(Ljava/lang/String;)V
    .registers 3

    .line 126
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    iget v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    .line 128
    iput-object p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->compilerFilter_:Ljava/lang/String;

    return-void
.end method

.method private setCompilerFilterBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 151
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->compilerFilter_:Ljava/lang/String;

    .line 152
    iget p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    return-void
.end method

.method private setFlags(I)V
    .registers 3

    .line 61
    iget v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    .line 62
    iput p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->flags_:I

    return-void
.end method

.method private setPriorityClass(I)V
    .registers 3

    .line 190
    iget v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    .line 191
    iput p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->priorityClass_:I

    return-void
.end method

.method private setReason(Ljava/lang/String;)V
    .registers 3

    .line 255
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 256
    iget v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    .line 257
    iput-object p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->reason_:Ljava/lang/String;

    return-void
.end method

.method private setReasonBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 280
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->reason_:Ljava/lang/String;

    .line 281
    iget p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 660
    sget-object p0, Lcom/android/server/art/proto/DexoptParamsProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 706
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 700
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 685
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/DexoptParamsProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 687
    const-class p1, Lcom/android/server/art/proto/DexoptParamsProto;

    monitor-enter p1

    .line 688
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/DexoptParamsProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 690
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 693
    sput-object p0, Lcom/android/server/art/proto/DexoptParamsProto;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 695
    :cond_30
    :goto_30
    monitor-exit p1

    return-object p0

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    return-object p0

    .line 682
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    return-object p0

    .line 668
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "flags_"

    const-string p2, "compilerFilter_"

    const-string p3, "priorityClass_"

    const-string v0, "reason_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 675
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1008\u0001\u0003\u1004\u0002\u0004\u1008\u0003"

    .line 678
    sget-object p2, Lcom/android/server/art/proto/DexoptParamsProto;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 665
    :pswitch_4f
    new-instance p0, Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/DexoptParamsProto$Builder;-><init>(Lcom/android/server/art/proto/DexoptParamsProto-IA;)V

    return-object p0

    .line 662
    :pswitch_55
    new-instance p0, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-direct {p0}, Lcom/android/server/art/proto/DexoptParamsProto;-><init>()V

    return-object p0

    nop

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_55
        :pswitch_4f
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getCompilerFilter()Ljava/lang/String;
    .registers 1

    .line 100
    iget-object p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->compilerFilter_:Ljava/lang/String;

    return-object p0
.end method

.method public getCompilerFilterBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 113
    iget-object p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->compilerFilter_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public getFlags()I
    .registers 1

    .line 50
    iget p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->flags_:I

    return p0
.end method

.method public getPriorityClass()I
    .registers 1

    .line 179
    iget p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->priorityClass_:I

    return p0
.end method

.method public getReason()Ljava/lang/String;
    .registers 1

    .line 229
    iget-object p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->reason_:Ljava/lang/String;

    return-object p0
.end method

.method public getReasonBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 1

    .line 242
    iget-object p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->reason_:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public hasCompilerFilter()Z
    .registers 1

    .line 88
    iget p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasFlags()Z
    .registers 2

    .line 38
    iget p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasPriorityClass()Z
    .registers 1

    .line 167
    iget p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasReason()Z
    .registers 1

    .line 217
    iget p0, p0, Lcom/android/server/art/proto/DexoptParamsProto;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
