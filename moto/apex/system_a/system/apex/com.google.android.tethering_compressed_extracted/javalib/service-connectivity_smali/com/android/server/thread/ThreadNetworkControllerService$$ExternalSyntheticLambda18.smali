.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

.field public final synthetic f$1:Landroid/net/thread/ThreadNetworkSpecifier;

.field public final synthetic f$2:Landroid/os/OutcomeReceiver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;->f$1:Landroid/net/thread/ThreadNetworkSpecifier;

    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;->f$2:Landroid/os/OutcomeReceiver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;->f$1:Landroid/net/thread/ThreadNetworkSpecifier;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;->f$2:Landroid/os/OutcomeReceiver;

    invoke-static {v0, v1, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->$r8$lambda$CcU-cBCtf51FWYVvpHPmH5mVw_g(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V

    return-void
.end method
