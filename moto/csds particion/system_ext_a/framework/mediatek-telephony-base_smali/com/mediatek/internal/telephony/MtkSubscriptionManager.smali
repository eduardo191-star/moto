.class public Lcom/mediatek/internal/telephony/MtkSubscriptionManager;
.super Ljava/lang/Object;
.source "MtkSubscriptionManager.java"


# static fields
.field private static final blacklist DBG:Z = false

.field public static final blacklist ENHANCED_VONR_SHOW_UI_ENABLED:Ljava/lang/String; = "vonr_ui_enabled"

.field public static final blacklist EXTRA_VALUE_NEW_SIM:I = 0x1

.field public static final blacklist EXTRA_VALUE_NOCHANGE:I = 0x4

.field public static final blacklist EXTRA_VALUE_REMOVE_SIM:I = 0x2

.field public static final blacklist EXTRA_VALUE_REPOSITION_SIM:I = 0x3

.field public static final blacklist INTENT_KEY_DETECT_STATUS:Ljava/lang/String; = "simDetectStatus"

.field public static final blacklist INTENT_KEY_PROP_KEY:Ljava/lang/String; = "simPropKey"

.field public static final blacklist INTENT_KEY_SIM_COUNT:Ljava/lang/String; = "simCount"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkSubscriptionManager"

.field private static final blacklist VDBG:Z = false


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    return-void
.end method

.method public static blacklist getSubIdUsingPhoneId(I)I
    .registers 4
    .param p0, "phoneId"    # I

    .line 91
    const/4 v0, -0x1

    .line 94
    .local v0, "subId":I
    :try_start_1
    const-string v1, "isub"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/ISub$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ISub;

    move-result-object v1

    .line 95
    .local v1, "iSub":Lcom/android/internal/telephony/ISub;
    if-eqz v1, :cond_12

    .line 96
    invoke-interface {v1, p0}, Lcom/android/internal/telephony/ISub;->getSubId(I)I

    move-result v2
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_11} :catch_13

    move v0, v2

    .line 100
    .end local v1    # "iSub":Lcom/android/internal/telephony/ISub;
    :cond_12
    goto :goto_14

    .line 98
    :catch_13
    move-exception v1

    .line 102
    :goto_14
    return v0
.end method
