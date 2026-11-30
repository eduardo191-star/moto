.class public final Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"

# interfaces
.implements Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;


# instance fields
.field private mSimSlot:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;I)V
    .registers 3

    .line 572
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 573
    iput p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;->mSimSlot:I

    return-void
.end method


# virtual methods
.method public onCarrierPrivilegesChanged(Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    .line 580
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierPrivilegedPackagesBySimSlot(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseArray;

    move-result-object p2

    iget v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;->mSimSlot:I

    invoke-virtual {p2, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 581
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mresetCarrierPrivilegedApps(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void
.end method
