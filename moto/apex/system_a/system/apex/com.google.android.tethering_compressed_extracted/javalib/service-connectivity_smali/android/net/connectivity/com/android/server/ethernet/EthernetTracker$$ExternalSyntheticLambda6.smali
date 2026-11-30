.class public final synthetic Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$2:Z

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$3:Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$2:Z

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;->f$3:Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->$r8$lambda$gqed_Me1_62TOAA4Lalc4LPbXCo(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    return-void
.end method
