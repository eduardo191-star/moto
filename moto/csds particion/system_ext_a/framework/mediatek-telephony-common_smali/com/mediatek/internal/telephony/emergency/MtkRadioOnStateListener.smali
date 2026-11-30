.class public Lcom/mediatek/internal/telephony/emergency/MtkRadioOnStateListener;
.super Lcom/android/internal/telephony/emergency/RadioOnStateListener;
.source "MtkRadioOnStateListener.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioOnStateListener"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method protected blacklist onHitMaxRetries(I)V
    .registers 5
    .param p1, "serviceState"    # I

    .line 51
    const-string v0, "persist.vendor.operator.optr"

    const-string v1, "OM"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OP12"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 52
    const-string v0, "vendor.ril.call.emci_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2b

    .line 55
    const-string v1, "MtkRadioOnStateListener"

    const-string v2, "onRetryTimeout: Radio is on and OOS. Cleaning up."

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnStateListener;->onComplete(Z)V

    .line 58
    :cond_2b
    return-void
.end method
