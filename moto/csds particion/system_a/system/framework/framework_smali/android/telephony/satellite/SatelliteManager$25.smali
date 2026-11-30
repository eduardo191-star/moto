.class Landroid/telephony/satellite/SatelliteManager$25;
.super Landroid/telephony/satellite/ISatelliteSupportedStateCallback$Stub;
.source "SatelliteManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/SatelliteManager;->registerForSupportedStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteSupportedStateCallback;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/telephony/satellite/SatelliteManager;

.field final synthetic blacklist val$callback:Landroid/telephony/satellite/SatelliteSupportedStateCallback;

.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Landroid/telephony/satellite/SatelliteManager;Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteSupportedStateCallback;)V
    .registers 4
    .param p1, "this$0"    # Landroid/telephony/satellite/SatelliteManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 2385
    iput-object p1, p0, Landroid/telephony/satellite/SatelliteManager$25;->this$0:Landroid/telephony/satellite/SatelliteManager;

    iput-object p2, p0, Landroid/telephony/satellite/SatelliteManager$25;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/telephony/satellite/SatelliteManager$25;->val$callback:Landroid/telephony/satellite/SatelliteSupportedStateCallback;

    invoke-direct {p0}, Landroid/telephony/satellite/ISatelliteSupportedStateCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onSatelliteSupportedStateChanged$0(Landroid/telephony/satellite/SatelliteSupportedStateCallback;Z)V
    .registers 2
    .param p0, "callback"    # Landroid/telephony/satellite/SatelliteSupportedStateCallback;
    .param p1, "supported"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2389
    invoke-interface {p0, p1}, Landroid/telephony/satellite/SatelliteSupportedStateCallback;->onSatelliteSupportedStateChanged(Z)V

    return-void
.end method

.method static synthetic blacklist lambda$onSatelliteSupportedStateChanged$1(Landroid/telephony/satellite/SatelliteSupportedStateCallback;Z)V
    .registers 3
    .param p0, "callback"    # Landroid/telephony/satellite/SatelliteSupportedStateCallback;
    .param p1, "supported"    # Z

    .line 2388
    new-instance v0, Landroid/telephony/satellite/SatelliteManager$25$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Landroid/telephony/satellite/SatelliteManager$25$$ExternalSyntheticLambda0;-><init>(Landroid/telephony/satellite/SatelliteSupportedStateCallback;Z)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    return-void
.end method


# virtual methods
.method public blacklist onSatelliteSupportedStateChanged(Z)V
    .registers 5
    .param p1, "supported"    # Z

    .line 2388
    iget-object v0, p0, Landroid/telephony/satellite/SatelliteManager$25;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/telephony/satellite/SatelliteManager$25;->val$callback:Landroid/telephony/satellite/SatelliteSupportedStateCallback;

    new-instance v2, Landroid/telephony/satellite/SatelliteManager$25$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Landroid/telephony/satellite/SatelliteManager$25$$ExternalSyntheticLambda1;-><init>(Landroid/telephony/satellite/SatelliteSupportedStateCallback;Z)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2391
    return-void
.end method
