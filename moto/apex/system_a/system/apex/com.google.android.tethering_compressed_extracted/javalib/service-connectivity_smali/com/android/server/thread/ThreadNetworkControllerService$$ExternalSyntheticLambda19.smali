.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->$r8$lambda$BwVyT2B5Ss-z5m2WPggug-ESwbY(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    return-void
.end method
