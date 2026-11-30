.class Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$1;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "TelephonySubscriptionTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;)V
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

    .line 141
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 1

    .line 144
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleSubscriptionsChanged()V

    return-void
.end method
