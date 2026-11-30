.class public final Lcom/mediatek/internal/telephony/util/MtkSmsCommonUtil;
.super Ljava/lang/Object;
.source "MtkSmsCommonUtil.java"


# static fields
.field private static final blacklist ENG:Z

.field public static final blacklist IS_EMERGENCY_CB_PRIMARY:Ljava/lang/String; = "isPrimary"

.field private static final blacklist IS_PRIVACY_PROTECTION_LOCK_SUPPORT:Z

.field private static final blacklist IS_WAPPUSH_SUPPORT:Z

.field public static final blacklist SELECT_BY_REFERENCE:Ljava/lang/String; = "address=? AND reference_number=? AND count=? AND deleted=0 AND sub_id=?"

.field public static final blacklist SQL_3GPP2_SMS:Ljava/lang/String; = " AND (destination_port & 262144=262144)"

.field public static final blacklist SQL_3GPP_SMS:Ljava/lang/String; = " AND (destination_port & 131072=131072)"

.field private static final blacklist TAG:Ljava/lang/String; = "MtkSmsCommonUtil"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 89
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/util/MtkSmsCommonUtil;->ENG:Z

    .line 116
    nop

    .line 117
    const-string v0, "ro.vendor.mtk_privacy_protection_lock"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/util/MtkSmsCommonUtil;->IS_PRIVACY_PROTECTION_LOCK_SUPPORT:Z

    .line 119
    nop

    .line 120
    const-string v0, "ro.vendor.mtk_wappush_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/util/MtkSmsCommonUtil;->IS_WAPPUSH_SUPPORT:Z

    .line 119
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist isWapPushSupport()Z
    .registers 1

    .line 123
    sget-boolean v0, Lcom/mediatek/internal/telephony/util/MtkSmsCommonUtil;->IS_WAPPUSH_SUPPORT:Z

    return v0
.end method
