.class public Lcom/android/server/art/BackgroundDexoptJobService;
.super Landroid/app/job/JobService;
.source "BackgroundDexoptJobService.java"


# direct methods
.method public static synthetic $r8$lambda$LYYHGtgy9fILBUijz0tPTdbPYUc(ILcom/android/server/art/BackgroundDexoptJob$JobType;)Z
    .registers 2

    .line 56
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getJobId()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method

.method static getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;
    .registers 4

    .line 55
    invoke-static {}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->values()[Lcom/android/server/art/BackgroundDexoptJob$JobType;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/BackgroundDexoptJobService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/art/BackgroundDexoptJobService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 56
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    const-class v1, Lcom/android/server/art/ArtManagerLocal;

    if-eqz v0, :cond_20

    .line 57
    invoke-static {v1}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    return-object p0

    :cond_20
    const v0, 0x1a951f5

    if-ne p0, v0, :cond_36

    .line 58
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 59
    invoke-static {v1}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    move-result-object p0

    return-object p0

    .line 61
    :cond_36
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown job ID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 3

    .line 45
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getJobId()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/BackgroundDexoptJobService;->getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/android/server/art/model/ArtServiceJobInterface;->onStartJob(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)Z

    move-result p0

    return p0
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 2

    .line 50
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getJobId()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/art/BackgroundDexoptJobService;->getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/model/ArtServiceJobInterface;->onStopJob(Landroid/app/job/JobParameters;)Z

    move-result p0

    return p0
.end method
