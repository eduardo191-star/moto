.class Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;
.super Ljava/lang/Object;
.source "TelephonyManagerShimImpl.java"

# interfaces
.implements Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;->addCarrierPrivilegesListener(ILjava/util/concurrent/Executor;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;

.field final synthetic val$listener:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    .registers 3

    .line 64
    iput-object p1, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;->this$0:Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;

    iput-object p2, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;->val$listener:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCarrierPrivilegesChanged(Ljava/util/Set;Ljava/util/Set;)V
    .registers 3

    .line 72
    invoke-static {p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1$$ExternalSyntheticBackport0;->m(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 73
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p2

    .line 74
    iget-object p0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;->val$listener:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;->onCarrierPrivilegesChanged(Ljava/util/List;[I)V

    return-void
.end method

.method public onCarrierServiceChanged(Ljava/lang/String;I)V
    .registers 3

    .line 80
    iget-object p0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;->val$listener:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;->onCarrierServiceChanged(Ljava/lang/String;I)V

    return-void
.end method
