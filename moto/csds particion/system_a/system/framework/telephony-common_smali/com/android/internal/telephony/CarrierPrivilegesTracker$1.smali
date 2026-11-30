.class Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;
.super Landroid/content/BroadcastReceiver;
.source "CarrierPrivilegesTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/CarrierPrivilegesTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/CarrierPrivilegesTracker;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/CarrierPrivilegesTracker;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 279
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;->this$0:Lcom/android/internal/telephony/CarrierPrivilegesTracker;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 15

    .line 282
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 285
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    const/4 v3, 0x2

    const/4 v4, -0x1

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/4 v7, 0x5

    const/4 v8, 0x1

    const/4 v9, 0x0

    sparse-switch v0, :sswitch_data_e8

    goto :goto_52

    :sswitch_1a
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v3

    goto :goto_53

    :sswitch_24
    const-string v0, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v9

    goto :goto_53

    :sswitch_2e
    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v6

    goto :goto_53

    :sswitch_36
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v7

    goto :goto_53

    :sswitch_3e
    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v5

    goto :goto_53

    :sswitch_48
    const-string v0, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v8

    goto :goto_53

    :cond_52
    :goto_52
    move v0, v4

    :goto_53
    const/4 v10, 0x6

    if-eqz v0, :cond_c3

    if-eq v0, v8, :cond_c3

    if-eq v0, v3, :cond_62

    if-eq v0, v5, :cond_62

    if-eq v0, v6, :cond_62

    if-eq v0, v7, :cond_62

    goto/16 :goto_e7

    .line 307
    :cond_62
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_6d

    .line 308
    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p2

    goto :goto_6e

    :cond_6d
    const/4 p2, 0x0

    .line 309
    :goto_6e
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 310
    invoke-static {}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to get package from Intent"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 314
    :cond_7e
    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 318
    :try_start_82
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_95

    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;->this$0:Lcom/android/internal/telephony/CarrierPrivilegesTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->-$$Nest$fgetmPackageManager(Lcom/android/internal/telephony/CarrierPrivilegesTracker;)Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 319
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result p1
    :try_end_92
    .catch Ljava/lang/IllegalArgumentException; {:try_start_82 .. :try_end_92} :catch_9a

    if-ne p1, v5, :cond_95

    goto :goto_96

    :cond_95
    move v8, v9

    :goto_96
    move v11, v9

    move v9, v8

    move v8, v11

    goto :goto_b2

    .line 323
    :catch_9a
    invoke-static {}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Package does not exist: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_b2
    if-nez v0, :cond_b8

    if-nez v9, :cond_b8

    if-eqz v8, :cond_b9

    :cond_b8
    move v7, v10

    .line 332
    :cond_b9
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;->this$0:Lcom/android/internal/telephony/CarrierPrivilegesTracker;

    invoke-virtual {p0, v7, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_e7

    .line 288
    :cond_c3
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 289
    const-string p2, "android.telephony.extra.SIM_STATE"

    invoke-virtual {p1, p2, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 290
    const-string v0, "phone"

    .line 291
    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p2, v8, :cond_de

    if-eq p2, v10, :cond_de

    if-eq p2, v7, :cond_de

    const/16 v0, 0xa

    if-eq p2, v0, :cond_de

    return-void

    .line 300
    :cond_de
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;->this$0:Lcom/android/internal/telephony/CarrierPrivilegesTracker;

    invoke-virtual {p0, v6, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_e7
    return-void

    :sswitch_data_e8
    .sparse-switch
        -0x44ff4dd4 -> :sswitch_48
        -0x304ed112 -> :sswitch_3e
        0xa480416 -> :sswitch_36
        0x1f50b9c2 -> :sswitch_2e
        0x272c3142 -> :sswitch_24
        0x5c1076e2 -> :sswitch_1a
    .end sparse-switch
.end method
