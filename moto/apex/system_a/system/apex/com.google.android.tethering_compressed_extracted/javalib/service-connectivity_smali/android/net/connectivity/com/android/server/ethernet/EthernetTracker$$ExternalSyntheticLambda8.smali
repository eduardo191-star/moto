.class public final synthetic Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;->f$1:Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;->f$1:Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->$r8$lambda$JeMZ8QDpith9G_G_G6zyXFZBIAg(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V

    return-void
.end method
