.class public final synthetic Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/stats/StatsManagerService$StatsdAction;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(J[B)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;->f$0:J

    iput-object p3, p0, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;->f$1:[B

    return-void
.end method


# virtual methods
.method public final run(Landroid/os/IStatsd;I)V
    .registers 5

    .line 0
    iget-wide v0, p0, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;->f$0:J

    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService$$ExternalSyntheticLambda1;->f$1:[B

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/stats/StatsManagerService;->$r8$lambda$6Y602vYjE8_ouQ3zgFvpsiegwTg(J[BLandroid/os/IStatsd;I)V

    return-void
.end method
