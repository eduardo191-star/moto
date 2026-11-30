.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SafetyCenterIssueId.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

.field public static final ISSUE_TYPE_ID_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/permission/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SAFETY_CENTER_ISSUE_KEY_FIELD_NUMBER:I = 0x4

.field public static final TASK_ID_FIELD_NUMBER:I = 0x6


# instance fields
.field private bitField0_:I

.field private issueTypeId_:Ljava/lang/String;

.field private safetyCenterIssueKey_:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

.field private taskId_:I


# direct methods
.method static bridge synthetic -$$Nest$msetIssueTypeId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->setIssueTypeId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 586
    new-instance v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;-><init>()V

    .line 589
    sput-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    .line 590
    const-class v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-static {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->issueTypeId_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;
    .registers 1

    .line 299
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;

    return-object v0
.end method

.method public static parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;
    .registers 1

    .line 601
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->getParserForType()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setIssueTypeId(Ljava/lang/String;)V
    .registers 3

    .line 143
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 144
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->bitField0_:I

    .line 145
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->issueTypeId_:Ljava/lang/String;

    return-void
.end method

.method private setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 2

    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->safetyCenterIssueKey_:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 60
    iget p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 534
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 579
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 572
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 557
    :pswitch_13
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 559
    const-class p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    monitor-enter p1

    .line 560
    :try_start_1a
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 562
    new-instance p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 565
    sput-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 567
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

    .line 554
    :pswitch_2f
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    return-object p0

    .line 542
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "safetyCenterIssueKey_"

    const-string p2, "issueTypeId_"

    const-string p3, "taskId_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 548
    const-string p1, "\u0001\u0003\u0000\u0001\u0004\u0006\u0003\u0000\u0000\u0000\u0004\u1009\u0000\u0005\u1008\u0001\u0006\u1004\u0002"

    .line 551
    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-static {p2, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 539
    :pswitch_47
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId-IA;)V

    return-object p0

    .line 536
    :pswitch_4d
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;-><init>()V

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getIssueTypeId()Ljava/lang/String;
    .registers 1

    .line 117
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->issueTypeId_:Ljava/lang/String;

    return-object p0
.end method

.method public getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->safetyCenterIssueKey_:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getDefaultInstance()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getTaskId()I
    .registers 1

    .line 196
    iget p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->taskId_:I

    return p0
.end method

.method public hasTaskId()Z
    .registers 1

    .line 184
    iget p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
