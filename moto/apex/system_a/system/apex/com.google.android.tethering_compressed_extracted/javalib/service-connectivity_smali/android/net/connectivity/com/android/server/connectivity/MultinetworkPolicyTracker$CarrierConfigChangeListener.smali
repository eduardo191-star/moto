.class Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;
.super Ljava/lang/Object;
.source "MultinetworkPolicyTracker.java"

# interfaces
.implements Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CarrierConfigChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 2

    .line 79
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    return-void
.end method


# virtual methods
.method public onCarrierConfigChanged(IIII)V
    .registers 5

    .line 87
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$mreevaluateInternal(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    return-void
.end method
