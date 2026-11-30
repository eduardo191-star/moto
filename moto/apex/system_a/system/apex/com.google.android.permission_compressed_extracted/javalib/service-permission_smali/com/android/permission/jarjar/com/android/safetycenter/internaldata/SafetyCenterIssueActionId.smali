.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SafetyCenterIssueActionId.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

.field private static volatile PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/permission/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SAFETY_CENTER_ISSUE_KEY_FIELD_NUMBER:I = 0x3

.field public static final SAFETY_SOURCE_ISSUE_ACTION_ID_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private safetyCenterIssueKey_:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

.field private safetySourceIssueActionId_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$msetSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSafetySourceIssueActionId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->setSafetySourceIssueActionId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 483
    new-instance v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;-><init>()V

    .line 486
    sput-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 487
    const-class v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-static {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->safetySourceIssueActionId_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;
    .registers 1

    .line 249
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    return-object v0
.end method

.method public static parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;
    .registers 1

    .line 498
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->getParserForType()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 2

    .line 137
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->safetyCenterIssueKey_:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 139
    iget p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->bitField0_:I

    return-void
.end method

.method private setSafetySourceIssueActionId(Ljava/lang/String;)V
    .registers 3

    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->bitField0_:I

    .line 77
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->safetySourceIssueActionId_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 432
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 476
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 469
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 454
    :pswitch_13
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 456
    const-class p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    monitor-enter p1

    .line 457
    :try_start_1a
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 459
    new-instance p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 462
    sput-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 464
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

    .line 451
    :pswitch_2f
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    return-object p0

    .line 440
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "safetySourceIssueActionId_"

    const-string p2, "safetyCenterIssueKey_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 445
    const-string p1, "\u0001\u0002\u0000\u0001\u0002\u0003\u0002\u0000\u0000\u0000\u0002\u1008\u0000\u0003\u1009\u0001"

    .line 448
    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-static {p2, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 437
    :pswitch_45
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId-IA;)V

    return-object p0

    .line 434
    :pswitch_4b
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;-><init>()V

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

.method public getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 1

    .line 126
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->safetyCenterIssueKey_:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getDefaultInstance()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getSafetySourceIssueActionId()Ljava/lang/String;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->safetySourceIssueActionId_:Ljava/lang/String;

    return-object p0
.end method
