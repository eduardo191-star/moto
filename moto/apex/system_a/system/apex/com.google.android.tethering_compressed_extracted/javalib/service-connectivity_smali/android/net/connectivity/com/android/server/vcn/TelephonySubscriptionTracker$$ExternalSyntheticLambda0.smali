.class public final synthetic Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->$r8$lambda$obRsv78kKZzCuNedwRLpuGuTmHo(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    return-void
.end method
