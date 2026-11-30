.class public Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;
.super Landroid/telephony/TelephonyCallback;
.source "MultinetworkPolicyTracker.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ActiveDataSubscriptionIdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ActiveDataSubscriptionIdListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;


# direct methods
.method protected constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 2

    .line 255
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveDataSubscriptionIdChanged(I)V
    .registers 6

    .line 259
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fgetmActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)I

    move-result v0

    if-ne v0, p1, :cond_9

    goto :goto_c

    :cond_9
    const/4 v0, -0x1

    if-ne p1, v0, :cond_d

    :goto_c
    return-void

    .line 263
    :cond_d
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onActiveDataSubscriptionIdChanged from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fgetmActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fgetmActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)I

    move-result v0

    .line 267
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fgetmTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)Landroid/telephony/TelephonyCallback;

    move-result-object v1

    .line 269
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;

    invoke-direct {v3, v2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fputmTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;Landroid/telephony/TelephonyCallback;)V

    .line 271
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fgetmTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)Landroid/telephony/TelephonyCallback;

    move-result-object v3

    invoke-static {v2, p1, v3}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$mregisterTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;ILandroid/telephony/TelephonyCallback;)V

    .line 272
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$fputmActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;I)V

    .line 274
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$munregisterTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;ILandroid/telephony/TelephonyCallback;)V

    .line 275
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$mreevaluateInternal(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    return-void
.end method
