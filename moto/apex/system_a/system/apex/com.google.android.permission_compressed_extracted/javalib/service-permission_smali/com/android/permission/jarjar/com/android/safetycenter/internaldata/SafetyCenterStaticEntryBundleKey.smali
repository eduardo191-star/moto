.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "SafetyCenterStaticEntryBundleKey.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

.field private static volatile PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/permission/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SUMMARY_FIELD_NUMBER:I = 0x2

.field public static final TITLE_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private summary_:Ljava/lang/String;

.field private title_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$msetSummary(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->setSummary(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTitle(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 505
    new-instance v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;-><init>()V

    .line 508
    sput-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    .line 509
    const-class v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-static {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->title_:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->summary_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;
    .registers 1

    .line 261
    sget-object v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;

    return-object v0
.end method

.method private setSummary(Ljava/lang/String;)V
    .registers 3

    .line 155
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 156
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->bitField0_:I

    .line 157
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->summary_:Ljava/lang/String;

    return-void
.end method

.method private setTitle(Ljava/lang/String;)V
    .registers 3

    .line 76
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    iget v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->bitField0_:I

    .line 78
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->title_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 454
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 498
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 491
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 476
    :pswitch_13
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 478
    const-class p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    monitor-enter p1

    .line 479
    :try_start_1a
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 481
    new-instance p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-direct {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 484
    sput-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->PARSER:Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 486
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

    .line 473
    :pswitch_2f
    sget-object p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    return-object p0

    .line 462
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "title_"

    const-string p2, "summary_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 467
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001"

    .line 470
    sget-object p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->DEFAULT_INSTANCE:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-static {p2, p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 459
    :pswitch_45
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey-IA;)V

    return-object p0

    .line 456
    :pswitch_4b
    new-instance p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;-><init>()V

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
