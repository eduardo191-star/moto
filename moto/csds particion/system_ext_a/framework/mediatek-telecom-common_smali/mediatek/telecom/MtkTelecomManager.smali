.class public Lmediatek/telecom/MtkTelecomManager;
.super Ljava/lang/Object;
.source "MtkTelecomManager.java"


# static fields
.field public static final blacklist ACTION_CALL_RECORD:Ljava/lang/String; = "mediatek.telecom.action.CALL_RECORD"

.field public static final blacklist ACTION_INCALL_SCREEN_STATE_CHANGED:Ljava/lang/String; = "mediatek.telecom.action.INCALL_SCREEN_STATE_CHANGED"

.field public static final blacklist ACTION_NEW_OUTGOING_CALL_UNDEMOTE:Ljava/lang/String; = "mediatek.intent.action.NEW_OUTGOING_CALL"

.field public static final blacklist ACTION_STOP_CALL_RECORD:Ljava/lang/String; = "mediatek.telecom.action.STOP_CALL_RECORD"

.field public static final blacklist CALL_RECORDING_EVENT_SHOW_TOAST:I = 0x0

.field public static final blacklist CALL_RECORDING_STATE_ACTIVE:I = 0x1

.field public static final blacklist CALL_RECORDING_STATE_IDLE:I = 0x0

.field public static final blacklist DISCONNECT_REASON_VOLTE_SS_DATA_OFF:Ljava/lang/String; = "disconnect.reason.volte.ss.data.off"

.field public static final blacklist EVENT_RTT_SUPPORT_CHANGED:Ljava/lang/String; = "mediatek.telecom.event.RTT_SUPPORT_CHANGED"

.field public static final blacklist EXTRA_CALLING_VIA_PHONE_ACCOUNT_HANDLE:Ljava/lang/String; = "mediatek.telecom.extra.CALLING_VIA_PHONE_ACCOUNT_HANDLE"

.field public static final blacklist EXTRA_CALL_RECORDING_STATE:Ljava/lang/String; = "mediatek.telecom.CALL_RECORDING_STATE"

.field public static final blacklist EXTRA_INCALL_SCREEN_SHOW:Ljava/lang/String; = "mediatek.telecom.extra.INCALL_SCREEN_SHOW"

.field public static final blacklist EXTRA_INCOMING_GWSD:Ljava/lang/String; = "mediatek.telecom.extra.EXTRA_INCOMING_GWSD"

.field public static final blacklist EXTRA_IS_RTT_EMERGENCY_CALLBACK:Ljava/lang/String; = "mediatek.telecom.extra.IS_RTT_EMERGENCY_CALLBACK"

.field public static final blacklist EXTRA_RTT_STATUS_LOCAL:Ljava/lang/String; = "mediatek.telecom.extra.RTT_STATUS_LOCAL"

.field public static final blacklist EXTRA_RTT_STATUS_REMOTE:Ljava/lang/String; = "mediatek.telecom.extra.RTT_STATUS_REMOTE"

.field public static final blacklist EXTRA_RTT_SUPPORT_LOCAL:Ljava/lang/String; = "mediatek.telecom.extra.RTT_SUPPORT_LOCAL"

.field public static final blacklist EXTRA_RTT_SUPPORT_REMOTE:Ljava/lang/String; = "mediatek.telecom.extra.RTT_SUPPORT_REMOTE"

.field public static final blacklist EXTRA_VIRTUAL_LINE_NUMBER:Ljava/lang/String; = "mediatek.telecom.extra.VIRTUAL_LINE_NUMBER"

.field public static final blacklist EXTRA_VOLTE_MARKED_AS_EMERGENCY:Ljava/lang/String; = "mediatek.telecom.extra.VOLTE_MARKED_AS_EMERGENCY"

.field public static final blacklist EXTRA_VOLTE_PAU:Ljava/lang/String; = "mediatek.telecom.extra.VOLTE_PAU"

.field public static final blacklist EXTRA_WAS_VIDEO_CALL:Ljava/lang/String; = "mediatek.telecom.extra.WAS_VIDEO_CALL"

.field public static final blacklist MTK_CONNECTION_EVENT_CALL_RECORDING_STATE_CHANGED:Ljava/lang/String; = "mediatek.telecom.CONNECTION_EVENT_CALL_RECORDING_STATE_CHANGED"

.field private static final blacklist TAG:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 51
    const-class v0, Lmediatek/telecom/MtkTelecomManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmediatek/telecom/MtkTelecomManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    return-void
.end method

.method public static blacklist createAdhocConferencePhoneAccount(Landroid/content/Context;)Landroid/telecom/PhoneAccountHandle;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .line 227
    nop

    .line 228
    const-string v0, "telecom"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 230
    .local v0, "telecomManager":Landroid/telecom/TelecomManager;
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getAllPhoneAccounts()Ljava/util/List;

    move-result-object v1

    .line 231
    .local v1, "phoneAccounts":Ljava/util/List;, "Ljava/util/List<Landroid/telecom/PhoneAccount;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 232
    .local v2, "conferenceAccounts":Ljava/util/List;, "Ljava/util/List<Landroid/telecom/PhoneAccount;>;"
    if-eqz v1, :cond_2e

    .line 233
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telecom/PhoneAccount;

    .line 234
    .local v4, "phoneAccount":Landroid/telecom/PhoneAccount;
    invoke-static {v4}, Lmediatek/telecom/MtkTelecomManager;->isAdhocConferenceSupported(Landroid/telecom/PhoneAccount;)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 235
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    .end local v4    # "phoneAccount":Landroid/telecom/PhoneAccount;
    :cond_2d
    goto :goto_18

    .line 240
    :cond_2e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_41

    .line 241
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telecom/PhoneAccount;

    invoke-virtual {v3}, Landroid/telecom/PhoneAccount;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object v3

    return-object v3

    .line 244
    :cond_41
    const/4 v3, 0x0

    return-object v3
.end method

.method private static blacklist isAdhocConferenceSupported(Landroid/telecom/PhoneAccount;)Z
    .registers 2
    .param p0, "phoneAccount"    # Landroid/telecom/PhoneAccount;

    .line 248
    if-eqz p0, :cond_c

    .line 249
    const/16 v0, 0x4000

    invoke-virtual {p0, v0}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 250
    const/4 v0, 0x1

    return v0

    .line 253
    :cond_c
    const/4 v0, 0x0

    return v0
.end method
