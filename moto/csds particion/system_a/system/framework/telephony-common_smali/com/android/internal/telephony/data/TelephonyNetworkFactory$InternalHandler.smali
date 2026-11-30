.class Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;
.super Landroid/os/Handler;
.source "TelephonyNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/TelephonyNetworkFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/data/TelephonyNetworkFactory;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;->this$0:Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    .line 185
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 190
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1b

    const/4 v1, 0x3

    if-eq v0, v1, :cond_15

    const/4 v1, 0x4

    if-eq v0, v1, :cond_f

    goto :goto_26

    .line 204
    :cond_f
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;->this$0:Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->-$$Nest$monReleaseNetworkFor(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;Landroid/os/Message;)V

    goto :goto_26

    .line 200
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;->this$0:Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->-$$Nest$monNeedNetworkFor(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;Landroid/os/Message;)V

    goto :goto_26

    .line 196
    :cond_1b
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;->this$0:Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    invoke-static {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->-$$Nest$monSubIdChange(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;)V

    goto :goto_26

    .line 192
    :cond_21
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;->this$0:Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    invoke-static {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->-$$Nest$monActivePhoneSwitch(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;)V

    :goto_26
    return-void
.end method
