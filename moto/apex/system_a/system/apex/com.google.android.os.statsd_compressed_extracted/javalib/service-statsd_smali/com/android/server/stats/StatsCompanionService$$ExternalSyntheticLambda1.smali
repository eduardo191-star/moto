.class public final synthetic Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:[Landroid/os/ParcelFileDescriptor;

.field public final synthetic f$2:Landroid/os/HandlerThread;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;[Landroid/os/ParcelFileDescriptor;Landroid/os/HandlerThread;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;->f$1:[Landroid/os/ParcelFileDescriptor;

    iput-object p3, p0, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;->f$2:Landroid/os/HandlerThread;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;->f$1:[Landroid/os/ParcelFileDescriptor;

    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService$$ExternalSyntheticLambda1;->f$2:Landroid/os/HandlerThread;

    invoke-static {v0, v1, p0}, Lcom/android/server/stats/StatsCompanionService;->$r8$lambda$MBPStrBhgnmbybdtzkoTAe-YOYw(Landroid/content/Context;[Landroid/os/ParcelFileDescriptor;Landroid/os/HandlerThread;)V

    return-void
.end method
