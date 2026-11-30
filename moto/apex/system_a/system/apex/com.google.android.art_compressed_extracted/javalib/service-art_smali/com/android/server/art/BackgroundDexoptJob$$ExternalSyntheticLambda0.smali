.class public final synthetic Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/BackgroundDexoptJob;

.field public final synthetic f$1:Lcom/android/server/art/BackgroundDexoptJob$JobType;

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/android/server/art/BackgroundDexoptJobService;

.field public final synthetic f$4:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;JLcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/art/BackgroundDexoptJob;

    iput-object p2, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    iput-wide p3, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$2:J

    iput-object p5, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/art/BackgroundDexoptJobService;

    iput-object p6, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$4:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/art/BackgroundDexoptJob;

    iget-object v1, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    iget-wide v2, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$2:J

    iget-object v4, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/art/BackgroundDexoptJobService;

    iget-object v5, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;->f$4:Landroid/app/job/JobParameters;

    move-object v6, p1

    check-cast v6, Lcom/android/server/art/BackgroundDexoptJob$Result;

    invoke-static/range {v0 .. v6}, Lcom/android/server/art/BackgroundDexoptJob;->$r8$lambda$TQ-NpmSN2uFJJM_aAHosO9YepxI(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;JLcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;Lcom/android/server/art/BackgroundDexoptJob$Result;)V

    return-void
.end method
