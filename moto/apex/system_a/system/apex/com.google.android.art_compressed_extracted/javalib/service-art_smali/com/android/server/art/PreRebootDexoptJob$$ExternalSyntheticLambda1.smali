.class public final synthetic Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/PreRebootDexoptJob;

.field public final synthetic f$1:Lcom/android/server/art/BackgroundDexoptJobService;

.field public final synthetic f$2:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/PreRebootDexoptJob;Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/art/PreRebootDexoptJob;

    iput-object p2, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/art/BackgroundDexoptJobService;

    iput-object p3, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;->f$2:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/art/PreRebootDexoptJob;

    iget-object v1, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/art/BackgroundDexoptJobService;

    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;->f$2:Landroid/app/job/JobParameters;

    invoke-static {v0, v1, p0}, Lcom/android/server/art/PreRebootDexoptJob;->$r8$lambda$tF6nK6I5-ZPB4J2WMuZz-Gduigo(Lcom/android/server/art/PreRebootDexoptJob;Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    return-void
.end method
