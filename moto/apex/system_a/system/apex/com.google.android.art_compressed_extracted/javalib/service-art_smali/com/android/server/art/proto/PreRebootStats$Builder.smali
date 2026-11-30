.class public final Lcom/android/server/art/proto/PreRebootStats$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "PreRebootStats.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PreRebootStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1581
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PreRebootStats;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/PreRebootStats-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addJobRuns(Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 1993
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1994
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$maddJobRuns(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$JobRun;)V

    return-object p0
.end method

.method public clearFailureReason()Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 2

    .line 2212
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2213
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$mclearFailureReason(Lcom/android/server/art/proto/PreRebootStats;)V

    return-object p0
.end method

.method public getFailedPackageCount()I
    .registers 1

    .line 1713
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getFailedPackageCount()I

    move-result p0

    return p0
.end method

.method public getFailureReason()Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 1

    .line 2195
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getFailureReason()Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object p0

    return-object p0
.end method

.method public getJobRunsList()Ljava/util/List;
    .registers 1

    .line 1908
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    .line 1909
    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getJobRunsList()Ljava/util/List;

    move-result-object p0

    .line 1908
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getJobScheduledTimestampMillis()J
    .registers 3

    .line 1869
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getJobScheduledTimestampMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getJobType()Lcom/android/server/art/proto/PreRebootStats$JobType;
    .registers 1

    .line 2141
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getJobType()Lcom/android/server/art/proto/PreRebootStats$JobType;

    move-result-object p0

    return-object p0
.end method

.method public getOptimizedPackageCount()I
    .registers 1

    .line 1661
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getOptimizedPackageCount()I

    move-result p0

    return p0
.end method

.method public getPackagesWithArtifactsBeforeRebootCount()I
    .registers 1

    .line 2075
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getPackagesWithArtifactsBeforeRebootCount()I

    move-result p0

    return p0
.end method

.method public getSkippedPackageCount()I
    .registers 1

    .line 1765
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getSkippedPackageCount()I

    move-result p0

    return p0
.end method

.method public getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 1

    .line 1617
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object p0

    return-object p0
.end method

.method public getTotalPackageCount()I
    .registers 1

    .line 1817
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats;->getTotalPackageCount()I

    move-result p0

    return p0
.end method

.method public setFailedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 1725
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1726
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetFailedPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V

    return-object p0
.end method

.method public setFailureReason(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 2203
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2204
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetFailureReason(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V

    return-object p0
.end method

.method public setJobRuns(ILcom/android/server/art/proto/PreRebootStats$JobRun$Builder;)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 4

    .line 1954
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1955
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    .line 1956
    invoke-virtual {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    .line 1955
    invoke-static {v0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetJobRuns(Lcom/android/server/art/proto/PreRebootStats;ILcom/android/server/art/proto/PreRebootStats$JobRun;)V

    return-object p0
.end method

.method public setJobScheduledTimestampMillis(J)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 4

    .line 1881
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1882
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetJobScheduledTimestampMillis(Lcom/android/server/art/proto/PreRebootStats;J)V

    return-object p0
.end method

.method public setJobType(Lcom/android/server/art/proto/PreRebootStats$JobType;)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 2149
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2150
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetJobType(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$JobType;)V

    return-object p0
.end method

.method public setOptimizedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 1673
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1674
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetOptimizedPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V

    return-object p0
.end method

.method public setPackagesWithArtifactsBeforeRebootCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 2089
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2090
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetPackagesWithArtifactsBeforeRebootCount(Lcom/android/server/art/proto/PreRebootStats;I)V

    return-object p0
.end method

.method public setSkippedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 1777
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1778
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetSkippedPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V

    return-object p0
.end method

.method public setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 1625
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1626
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetStatus(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$Status;)V

    return-object p0
.end method

.method public setTotalPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 3

    .line 1829
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1830
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PreRebootStats;->-$$Nest$msetTotalPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V

    return-object p0
.end method
