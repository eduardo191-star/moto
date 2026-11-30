.class Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$2;
.super Ljava/lang/Object;
.source "TelephonySubscriptionTracker.java"

# interfaces
.implements Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->registerCarrierPrivilegesCallbacks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;)V
    .registers 2

    .line 177
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$2;->this$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCarrierPrivilegesChanged(Ljava/util/Set;Ljava/util/Set;)V
    .registers 3

    .line 185
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$2;->this$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleSubscriptionsChanged()V

    return-void
.end method
