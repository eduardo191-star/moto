.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SafetyCenterEntryId.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

.field private static volatile PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/permission/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SAFETY_SOURCE_ID_FIELD_NUMBER:I = 0x1

.field public static final USER_ID_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private safetySourceId_:Ljava/lang/String;

.field private userId_:I


# direct methods
.method static bridge synthetic -$$Nest$msetSafetySourceId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->setSafetySourceId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUserId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->setUserId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 446
    new-instance v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;-><init>()V

    .line 449
    sput-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    .line 450
    const-class v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-static {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->safetySourceId_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;
    .registers 1

    .line 231
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    return-object v0
.end method

.method public static parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;
    .registers 1

    .line 461
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->getParserForType()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setSafetySourceId(Ljava/lang/String;)V
    .registers 3

    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->bitField0_:I

    .line 77
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->safetySourceId_:Ljava/lang/String;

    return-void
.end method

.method private setUserId(I)V
    .registers 3

    .line 139
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->bitField0_:I

    .line 140
    iput p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->userId_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 395
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 439
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 432
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 417
    :pswitch_13
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 419
    const-class p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    monitor-enter p1

    .line 420
    :try_start_1a
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 422
    new-instance p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 425
    sput-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 427
    :cond_2a
    :goto_2a
    monitor-exit p1

    return-object p0

    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw p0

    :cond_2e
    return-object p0

    .line 414
    :pswitch_2f
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    return-object p0

    .line 403
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "safetySourceId_"

    const-string p2, "userId_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 408
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1004\u0001"

    .line 411
    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-static {p2, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 400
    :pswitch_45
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId-IA;)V

    return-object p0

    .line 397
    :pswitch_4b
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;-><init>()V

    return-object p0

    nop

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_45
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getSafetySourceId()Ljava/lang/String;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->safetySourceId_:Ljava/lang/String;

    return-object p0
.end method

.method public getUserId()I
    .registers 1

    .line 128
    iget p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->userId_:I

    return p0
.end method
