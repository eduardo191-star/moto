.class public Lcom/mediatek/internal/os/PolicySelector;
.super Ljava/lang/Object;
.source "PolicySelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/os/PolicySelector$BoostMode;
    }
.end annotation


# static fields
.field public static final blacklist MTK_HBT_ON_64BIT_ONLY_CHIP:Z

.field private static final blacklist PROP_APP32_BOOST_MODE:Ljava/lang/String; = "ro.vendor.mtk.app32_boost_support"

.field private static final blacklist PROP_HBT_DYN_MODE:Ljava/lang/String; = "ro.vendor.mtk.hbt_dyn_type"

.field private static final blacklist PROP_HBT_DYN_MODE2:Ljava/lang/String; = "persist.vendor.mtk.hbt_dyn_type"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 14
    nop

    .line 15
    const-string v0, "ro.vendor.mtk.hbt_binfmt_misc_support"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/os/PolicySelector;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    .line 14
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Lcom/mediatek/internal/os/AppDispatchPolicy;
    .registers 1

    .line 67
    invoke-static {}, Lcom/mediatek/internal/os/PolicySelector;->getBoostMode()I

    move-result v0

    packed-switch v0, :pswitch_data_22

    .line 79
    const/4 v0, 0x0

    return-object v0

    .line 75
    :pswitch_9
    new-instance v0, Lcom/mediatek/internal/os/CustomPolicy;

    invoke-direct {v0}, Lcom/mediatek/internal/os/CustomPolicy;-><init>()V

    return-object v0

    .line 73
    :pswitch_f
    new-instance v0, Lcom/mediatek/internal/os/BlacklistPolicy;

    invoke-direct {v0}, Lcom/mediatek/internal/os/BlacklistPolicy;-><init>()V

    return-object v0

    .line 71
    :pswitch_15
    new-instance v0, Lcom/mediatek/internal/os/WhitelistPolicy;

    invoke-direct {v0}, Lcom/mediatek/internal/os/WhitelistPolicy;-><init>()V

    return-object v0

    .line 69
    :pswitch_1b
    new-instance v0, Lcom/mediatek/internal/os/AlwaysOnPolicy;

    invoke-direct {v0}, Lcom/mediatek/internal/os/AlwaysOnPolicy;-><init>()V

    return-object v0

    nop

    :pswitch_data_22
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_15
        :pswitch_f
        :pswitch_9
    .end packed-switch
.end method

.method private static blacklist getBoostMode()I
    .registers 2

    .line 40
    const/4 v0, 0x0

    .line 42
    .local v0, "boostMode":I
    const/16 v1, 0x21

    invoke-static {v1}, Lcom/mediatek/internal/os/BoardApiLevelChecker;->check(I)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 43
    const-string v1, "ro.vendor.mtk.app32_boost_support"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 45
    :cond_f
    return v0
.end method

.method public static blacklist getDyn()I
    .registers 3

    .line 54
    const-string v0, "ro.vendor.mtk.hbt_dyn_type"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 55
    .local v0, "dynmode":I
    if-ne v0, v1, :cond_f

    .line 56
    const-string v2, "persist.vendor.mtk.hbt_dyn_type"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 58
    :cond_f
    return v0
.end method
