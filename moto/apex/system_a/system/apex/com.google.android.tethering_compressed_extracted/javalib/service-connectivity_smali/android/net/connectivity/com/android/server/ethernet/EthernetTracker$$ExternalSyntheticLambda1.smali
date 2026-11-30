.class public final synthetic Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iput p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->$r8$lambda$c-W_T-mWGbu3ujxt1niv_IHl72A(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;I)V

    return-void
.end method
