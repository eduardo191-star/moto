.class public final Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "FlagValue.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ConstrainedValue"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$ValueCase;,
        Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;"
    }
.end annotation


# static fields
.field public static final blacklist APPLY_EVEN_IF_CRONET_TELEMETRY_DISABLED_FIELD_NUMBER:I = 0x8

.field public static final blacklist APP_ID_FIELD_NUMBER:I = 0x1

.field public static final blacklist BOOL_VALUE_FIELD_NUMBER:I = 0x3

.field public static final blacklist BYTES_VALUE_FIELD_NUMBER:I = 0x7

.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

.field public static final blacklist FLOAT_VALUE_FIELD_NUMBER:I = 0x5

.field public static final blacklist INT_VALUE_FIELD_NUMBER:I = 0x4

.field public static final blacklist MIN_VERSION_FIELD_NUMBER:I = 0x2

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist STRING_VALUE_FIELD_NUMBER:I = 0x6


# instance fields
.field private blacklist appId_:Ljava/lang/String;

.field private blacklist applyEvenIfCronetTelemetryDisabled_:Z

.field private blacklist bitField0_:I

.field private blacklist minVersion_:Ljava/lang/String;

.field private blacklist valueCase_:I

.field private blacklist value_:Ljava/lang/Object;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mclearAppId(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearAppId()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearApplyEvenIfCronetTelemetryDisabled(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearApplyEvenIfCronetTelemetryDisabled()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearBoolValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearBoolValue()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearBytesValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearBytesValue()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearFloatValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearFloatValue()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearIntValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearIntValue()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearMinVersion(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearMinVersion()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearStringValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearStringValue()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->clearValue()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetAppId(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setAppId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetAppIdBytes(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setAppIdBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetApplyEvenIfCronetTelemetryDisabled(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setApplyEvenIfCronetTelemetryDisabled(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetBoolValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setBoolValue(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetBytesValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setBytesValue(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetFloatValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;F)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setFloatValue(F)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetIntValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setIntValue(J)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetMinVersion(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setMinVersion(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetMinVersionBytes(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setMinVersionBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetStringValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setStringValue(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetStringValueBytes(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->setStringValueBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 1591
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;-><init>()V

    .line 1594
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1595
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1597
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 250
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 255
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 251
    const-string v0, ""

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->appId_:Ljava/lang/String;

    .line 252
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->minVersion_:Ljava/lang/String;

    .line 253
    return-void
.end method

.method private blacklist clearAppId()V
    .registers 2

    .line 376
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 377
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getAppId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->appId_:Ljava/lang/String;

    .line 378
    return-void
.end method

.method private blacklist clearApplyEvenIfCronetTelemetryDisabled()V
    .registers 2

    .line 644
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 645
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->applyEvenIfCronetTelemetryDisabled_:Z

    .line 646
    return-void
.end method

.method private blacklist clearBoolValue()V
    .registers 3

    .line 680
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    .line 681
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 682
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 684
    :cond_b
    return-void
.end method

.method private blacklist clearBytesValue()V
    .registers 3

    .line 859
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_b

    .line 860
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 861
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 863
    :cond_b
    return-void
.end method

.method private blacklist clearFloatValue()V
    .registers 3

    .line 756
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_b

    .line 757
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 758
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 760
    :cond_b
    return-void
.end method

.method private blacklist clearIntValue()V
    .registers 3

    .line 718
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_b

    .line 719
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 720
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 722
    :cond_b
    return-void
.end method

.method private blacklist clearMinVersion()V
    .registers 2

    .line 517
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 518
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getMinVersion()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->minVersion_:Ljava/lang/String;

    .line 519
    return-void
.end method

.method private blacklist clearStringValue()V
    .registers 3

    .line 811
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    .line 812
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 813
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 815
    :cond_b
    return-void
.end method

.method private blacklist clearValue()V
    .registers 2

    .line 300
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 301
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 302
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 1

    .line 1600
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 1

    .line 942
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 945
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 918
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 925
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 881
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 888
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 930
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 937
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 905
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 912
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 868
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 875
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 893
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 900
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;"
        }
    .end annotation

    .line 1606
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setAppId(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 362
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 363
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 364
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->appId_:Ljava/lang/String;

    .line 365
    return-void
.end method

.method private blacklist setAppIdBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 391
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->appId_:Ljava/lang/String;

    .line 392
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 393
    return-void
.end method

.method private blacklist setApplyEvenIfCronetTelemetryDisabled(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 620
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 621
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->applyEvenIfCronetTelemetryDisabled_:Z

    .line 622
    return-void
.end method

.method private blacklist setBoolValue(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 673
    const/4 v0, 0x3

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 674
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 675
    return-void
.end method

.method private blacklist setBytesValue(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 851
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 852
    .local v0, "valueClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x7

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 853
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 854
    return-void
.end method

.method private blacklist setFloatValue(F)V
    .registers 3
    .param p1, "value"    # F

    .line 749
    const/4 v0, 0x5

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 750
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 751
    return-void
.end method

.method private blacklist setIntValue(J)V
    .registers 4
    .param p1, "value"    # J

    .line 711
    const/4 v0, 0x4

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 712
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 713
    return-void
.end method

.method private blacklist setMinVersion(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 493
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 494
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 495
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->minVersion_:Ljava/lang/String;

    .line 496
    return-void
.end method

.method private blacklist setMinVersionBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 542
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->minVersion_:Ljava/lang/String;

    .line 543
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    .line 544
    return-void
.end method

.method private blacklist setStringValue(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 803
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 804
    const/4 v0, 0x6

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 805
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 806
    return-void
.end method

.method private blacklist setStringValueBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 822
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    .line 823
    const/4 v0, 0x6

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    .line 824
    return-void
.end method


# virtual methods
.method protected final blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11
    .param p1, "method"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;
    .param p2, "arg0"    # Ljava/lang/Object;
    .param p3, "arg1"    # Ljava/lang/Object;

    .line 1537
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_58

    .line 1584
    throw v1

    .line 1577
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1562
    :pswitch_13
    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1563
    .local v1, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;>;"
    if-nez v1, :cond_2e

    .line 1564
    const-class v2, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    monitor-enter v2

    .line 1565
    :try_start_1a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v1, v0

    .line 1566
    if-nez v1, :cond_29

    .line 1567
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-direct {v0, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v1, v0

    .line 1570
    sput-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1572
    :cond_29
    monitor-exit v2

    goto :goto_2e

    :catchall_2b
    move-exception v0

    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v0

    .line 1574
    :cond_2e
    :goto_2e
    return-object v1

    .line 1559
    .end local v1    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0

    .line 1545
    :pswitch_32
    const-string v1, "value_"

    const-string v2, "valueCase_"

    const-string v3, "bitField0_"

    const-string v4, "appId_"

    const-string v5, "minVersion_"

    const-string v6, "applyEvenIfCronetTelemetryDisabled_"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 1553
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0008\u0001\u0001\u0001\u0008\u0008\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003:\u0000\u00045\u0000\u00054\u0000\u0006;\u0000\u0007=\u0000\u0008\u1007\u0002"

    .line 1556
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 1542
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_4b
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue-IA;)V

    return-object v0

    .line 1539
    :pswitch_51
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;-><init>()V

    return-object v0

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_51
        :pswitch_4b
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist getAppId()Ljava/lang/String;
    .registers 2

    .line 332
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->appId_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getAppIdBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 347
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->appId_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getApplyEvenIfCronetTelemetryDisabled()Z
    .registers 2

    .line 596
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->applyEvenIfCronetTelemetryDisabled_:Z

    return v0
.end method

.method public blacklist getBoolValue()Z
    .registers 3

    .line 663
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    .line 664
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 666
    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getBytesValue()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 3

    .line 841
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_a

    .line 842
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v0

    .line 844
    :cond_a
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v0
.end method

.method public blacklist getFloatValue()F
    .registers 3

    .line 739
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_e

    .line 740
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0

    .line 742
    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getIntValue()J
    .registers 3

    .line 701
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    .line 702
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 704
    :cond_e
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public blacklist getMinVersion()Ljava/lang/String;
    .registers 2

    .line 443
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->minVersion_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMinVersionBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 468
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->minVersion_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStringValue()Ljava/lang/String;
    .registers 4

    .line 777
    const-string v0, ""

    .line 778
    .local v0, "ref":Ljava/lang/String;
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_c

    .line 779
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Ljava/lang/String;

    .line 781
    :cond_c
    return-object v0
.end method

.method public blacklist getStringValueBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 4

    .line 790
    const-string v0, ""

    .line 791
    .local v0, "ref":Ljava/lang/String;
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_c

    .line 792
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->value_:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Ljava/lang/String;

    .line 794
    :cond_c
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getValueCase()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$ValueCase;
    .registers 2

    .line 295
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$ValueCase;->forNumber(I)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$ValueCase;

    move-result-object v0

    return-object v0
.end method

.method public blacklist hasAppId()Z
    .registers 3

    .line 318
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method

.method public blacklist hasApplyEvenIfCronetTelemetryDisabled()Z
    .registers 2

    .line 571
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasBoolValue()Z
    .registers 3

    .line 655
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist hasBytesValue()Z
    .registers 3

    .line 833
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist hasFloatValue()Z
    .registers 3

    .line 731
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist hasIntValue()Z
    .registers 3

    .line 693
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist hasMinVersion()Z
    .registers 2

    .line 419
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->bitField0_:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasStringValue()Z
    .registers 3

    .line 769
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->valueCase_:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method
