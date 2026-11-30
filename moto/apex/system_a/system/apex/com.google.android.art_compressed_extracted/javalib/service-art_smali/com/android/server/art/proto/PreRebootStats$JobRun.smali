.class public final Lcom/android/server/art/proto/PreRebootStats$JobRun;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "PreRebootStats.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PreRebootStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "JobRun"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

.field public static final JOB_ENDED_TIMESTAMP_MILLIS_FIELD_NUMBER:I = 0x2

.field public static final JOB_STARTED_TIMESTAMP_MILLIS_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private jobEndedTimestampMillis_:J

.field private jobStartedTimestampMillis_:J


# direct methods
.method static bridge synthetic -$$Nest$msetJobEndedTimestampMillis(Lcom/android/server/art/proto/PreRebootStats$JobRun;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->setJobEndedTimestampMillis(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetJobStartedTimestampMillis(Lcom/android/server/art/proto/PreRebootStats$JobRun;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->setJobStartedTimestampMillis(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PreRebootStats$JobRun;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 864
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-direct {v0}, Lcom/android/server/art/proto/PreRebootStats$JobRun;-><init>()V

    .line 867
    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    .line 868
    const-class v1, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 498
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/PreRebootStats$JobRun;
    .registers 1

    .line 873
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;
    .registers 1

    .line 678
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    return-object v0
.end method

.method public static newBuilder(Lcom/android/server/art/proto/PreRebootStats$JobRun;)Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;
    .registers 2

    .line 681
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-virtual {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    return-object p0
.end method

.method private setJobEndedTimestampMillis(J)V
    .registers 4

    .line 586
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->bitField0_:I

    .line 587
    iput-wide p1, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->jobEndedTimestampMillis_:J

    return-void
.end method

.method private setJobStartedTimestampMillis(J)V
    .registers 4

    .line 536
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->bitField0_:I

    .line 537
    iput-wide p1, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->jobStartedTimestampMillis_:J

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 813
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 857
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 851
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 836
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 838
    const-class p1, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    monitor-enter p1

    .line 839
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 841
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 844
    sput-object p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 846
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

    .line 833
    :pswitch_35
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    return-object p0

    .line 821
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "jobStartedTimestampMillis_"

    const-string p2, "jobEndedTimestampMillis_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 826
    const-string p1, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1002\u0000\u0002\u1002\u0001"

    .line 829
    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$JobRun;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 818
    :pswitch_4b
    new-instance p0, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;-><init>(Lcom/android/server/art/proto/PreRebootStats-IA;)V

    return-object p0

    .line 815
    :pswitch_51
    new-instance p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats$JobRun;-><init>()V

    return-object p0

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_51
        :pswitch_4b
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getJobEndedTimestampMillis()J
    .registers 3

    .line 575
    iget-wide v0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->jobEndedTimestampMillis_:J

    return-wide v0
.end method

.method public getJobStartedTimestampMillis()J
    .registers 3

    .line 525
    iget-wide v0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->jobStartedTimestampMillis_:J

    return-wide v0
.end method

.method public hasJobEndedTimestampMillis()Z
    .registers 1

    .line 563
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasJobStartedTimestampMillis()Z
    .registers 2

    .line 513
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats$JobRun;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
