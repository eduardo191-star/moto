.class public Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;
.super Ljava/lang/Object;
.source "PreRebootStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/prereboot/PreRebootStatsReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ProgressSession"
.end annotation


# instance fields
.field private mStatsBuilder:Lcom/android/server/art/proto/PreRebootStats$Builder;

.field final synthetic this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;


# direct methods
.method public constructor <init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    invoke-static {p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$mload(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->mStatsBuilder:Lcom/android/server/art/proto/PreRebootStats$Builder;

    return-void
.end method


# virtual methods
.method public recordProgress(IIIII)V
    .registers 8

    .line 150
    iget-object v0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->mStatsBuilder:Lcom/android/server/art/proto/PreRebootStats$Builder;

    invoke-virtual {v0}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v0

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne v0, v1, :cond_b

    return-void

    .line 155
    :cond_b
    iget-object v0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->mStatsBuilder:Lcom/android/server/art/proto/PreRebootStats$Builder;

    invoke-virtual {v0, p1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setSkippedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    .line 156
    invoke-virtual {p1, p2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setOptimizedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    .line 157
    invoke-virtual {p1, p3}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setFailedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    .line 158
    invoke-virtual {p1, p4}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setTotalPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    .line 159
    invoke-virtual {p1, p5}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setPackagesWithArtifactsBeforeRebootCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    .line 161
    iget-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->mStatsBuilder:Lcom/android/server/art/proto/PreRebootStats$Builder;

    invoke-static {p1, p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$msave(Lcom/android/server/art/prereboot/PreRebootStatsReporter;Lcom/android/server/art/proto/PreRebootStats$Builder;)V

    return-void
.end method
