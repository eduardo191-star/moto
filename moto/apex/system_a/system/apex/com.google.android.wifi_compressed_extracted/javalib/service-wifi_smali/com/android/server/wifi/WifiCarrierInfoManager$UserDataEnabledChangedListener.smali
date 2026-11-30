.class public final Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;
.super Landroid/telephony/TelephonyCallback;
.source "WifiCarrierInfoManager.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$DataEnabledListener;


# instance fields
.field private final mSubscriptionId:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;I)V
    .registers 3

    .line 300
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 301
    iput p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->mSubscriptionId:I

    return-void
.end method


# virtual methods
.method public onDataEnabledChanged(ZI)V
    .registers 5

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mobile data change by reason "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_14

    .line 307
    const-string p2, "enabled"

    goto :goto_16

    :cond_14
    const-string p2, "disabled"

    :goto_16
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " for subId: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->mSubscriptionId:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 306
    const-string v0, "WifiCarrierInfoManager"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmUserDataEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;

    move-result-object p2

    iget v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->mSubscriptionId:I

    invoke-virtual {p2, v0, p1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    if-nez p1, :cond_56

    .line 311
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmOnCarrierOffloadDisabledListeners(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_43
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;

    .line 312
    iget v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->mSubscriptionId:I

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;->onCarrierOffloadDisabled(IZ)V

    goto :goto_43

    :cond_56
    return-void
.end method

.method public unregisterListener()V
    .registers 3

    .line 321
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmTelephonyManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->mSubscriptionId:I

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 322
    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    return-void
.end method
