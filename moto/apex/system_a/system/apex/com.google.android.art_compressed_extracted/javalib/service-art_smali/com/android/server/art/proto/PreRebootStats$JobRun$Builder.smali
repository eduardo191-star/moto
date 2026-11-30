.class public final Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "PreRebootStats.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PreRebootStats$JobRun;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 698
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PreRebootStats$JobRun;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/PreRebootStats-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setJobEndedTimestampMillis(J)Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;
    .registers 4

    .line 788
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 789
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->-$$Nest$msetJobEndedTimestampMillis(Lcom/android/server/art/proto/PreRebootStats$JobRun;J)V

    return-object p0
.end method

.method public setJobStartedTimestampMillis(J)Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;
    .registers 4

    .line 736
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 737
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->-$$Nest$msetJobStartedTimestampMillis(Lcom/android/server/art/proto/PreRebootStats$JobRun;J)V

    return-object p0
.end method
