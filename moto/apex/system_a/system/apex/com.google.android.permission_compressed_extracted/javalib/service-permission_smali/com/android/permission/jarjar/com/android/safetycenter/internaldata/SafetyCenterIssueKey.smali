.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SafetyCenterIssueKey.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

.field private static volatile PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/permission/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SAFETY_SOURCE_ID_FIELD_NUMBER:I = 0x1

.field public static final SAFETY_SOURCE_ISSUE_ID_FIELD_NUMBER:I = 0x2

.field public static final USER_ID_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private safetySourceId_:Ljava/lang/String;

.field private safetySourceIssueId_:Ljava/lang/String;

.field private userId_:I


# direct methods
.method static bridge synthetic -$$Nest$msetSafetySourceId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->setSafetySourceId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSafetySourceIssueId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->setSafetySourceIssueId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUserId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->setUserId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 608
    new-instance v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;-><init>()V

    .line 611
    sput-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 612
    const-class v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->safetySourceId_:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->safetySourceIssueId_:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 1

    .line 617
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;
    .registers 1

    .line 311
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    return-object v0
.end method

.method public static parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;
    .registers 1

    .line 623
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->getParserForType()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setSafetySourceId(Ljava/lang/String;)V
    .registers 3

    .line 76
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->bitField0_:I

    .line 78
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->safetySourceId_:Ljava/lang/String;

    return-void
.end method

.method private setSafetySourceIssueId(Ljava/lang/String;)V
    .registers 3

    .line 155
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 156
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->bitField0_:I

    .line 157
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->safetySourceIssueId_:Ljava/lang/String;

    return-void
.end method

.method private setUserId(I)V
    .registers 3

    .line 219
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->bitField0_:I

    .line 220
    iput p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->userId_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 556
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 601
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 594
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 579
    :pswitch_13
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 581
    const-class p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    monitor-enter p1

    .line 582
    :try_start_1a
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 584
    new-instance p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 587
    sput-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 589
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

    .line 576
    :pswitch_2f
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    return-object p0

    .line 564
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "safetySourceId_"

    const-string p2, "safetySourceIssueId_"

    const-string p3, "userId_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 570
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\u1004\u0002"

    .line 573
    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {p2, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 561
    :pswitch_47
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey-IA;)V

    return-object p0

    .line 558
    :pswitch_4d
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;-><init>()V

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

.method public getSafetySourceId()Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->safetySourceId_:Ljava/lang/String;

    return-object p0
.end method

.method public getSafetySourceIssueId()Ljava/lang/String;
    .registers 1

    .line 129
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->safetySourceIssueId_:Ljava/lang/String;

    return-object p0
.end method

.method public getUserId()I
    .registers 1

    .line 208
    iget p0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->userId_:I

    return p0
.end method
