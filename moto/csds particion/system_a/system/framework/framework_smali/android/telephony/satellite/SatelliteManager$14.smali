.class Landroid/telephony/satellite/SatelliteManager$14;
.super Landroid/telephony/satellite/ISatelliteModemStateCallback$Stub;
.source "SatelliteManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/SatelliteManager;->registerForModemStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteModemStateCallback;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/telephony/satellite/SatelliteManager;

.field final synthetic blacklist val$callback:Landroid/telephony/satellite/SatelliteModemStateCallback;

.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Landroid/telephony/satellite/SatelliteManager;Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteModemStateCallback;)V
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

    .line 1499
    iput-object p1, p0, Landroid/telephony/satellite/SatelliteManager$14;->this$0:Landroid/telephony/satellite/SatelliteManager;

    iput-object p2, p0, Landroid/telephony/satellite/SatelliteManager$14;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/telephony/satellite/SatelliteManager$14;->val$callback:Landroid/telephony/satellite/SatelliteModemStateCallback;

    invoke-direct {p0}, Landroid/telephony/satellite/ISatelliteModemStateCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onSatelliteModemStateChanged$0(Landroid/telephony/satellite/SatelliteModemStateCallback;I)V
    .registers 2
    .param p0, "callback"    # Landroid/telephony/satellite/SatelliteModemStateCallback;
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1503
    invoke-interface {p0, p1}, Landroid/telephony/satellite/SatelliteModemStateCallback;->onSatelliteModemStateChanged(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSatelliteModemStateChanged$1(Landroid/telephony/satellite/SatelliteModemStateCallback;I)V
    .registers 3
    .param p0, "callback"    # Landroid/telephony/satellite/SatelliteModemStateCallback;
    .param p1, "state"    # I

    .line 1502
    new-instance v0, Landroid/telephony/satellite/SatelliteManager$14$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Landroid/telephony/satellite/SatelliteManager$14$$ExternalSyntheticLambda0;-><init>(Landroid/telephony/satellite/SatelliteModemStateCallback;I)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    return-void
.end method


# virtual methods
.method public blacklist onSatelliteModemStateChanged(I)V
    .registers 5
    .param p1, "state"    # I

    .line 1502
    iget-object v0, p0, Landroid/telephony/satellite/SatelliteManager$14;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/telephony/satellite/SatelliteManager$14;->val$callback:Landroid/telephony/satellite/SatelliteModemStateCallback;

    new-instance v2, Landroid/telephony/satellite/SatelliteManager$14$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Landroid/telephony/satellite/SatelliteManager$14$$ExternalSyntheticLambda1;-><init>(Landroid/telephony/satellite/SatelliteModemStateCallback;I)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1504
    return-void
.end method
