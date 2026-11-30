.class public final Lcom/mediatek/internal/R$bool;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "bool"
.end annotation


# static fields
.field public static final blacklist config_ntp_by_mobile:I = 0x8080000

.field public static final blacklist config_screenBrightnessVirtualValues:I = 0x8080001

.field public static final blacklist config_skip_network_validation:I = 0x8080002

.field public static final blacklist config_wifi_framework_stop_scan_after_screen_off_support:I = 0x8080004

.field public static final blacklist is_captive_over_mobile:I = 0x8080005

.field public static final blacklist is_mobile_hotspot_always_on_while_plugged:I = 0x8080006

.field public static final blacklist is_mobile_provision_enabled:I = 0x8080007


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
