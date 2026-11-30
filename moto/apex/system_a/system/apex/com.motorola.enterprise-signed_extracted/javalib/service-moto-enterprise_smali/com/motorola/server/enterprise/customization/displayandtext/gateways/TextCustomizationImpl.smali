.class public Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;
.super Ljava/lang/Object;
.source "TextCustomizationImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;


# static fields
.field private static final TAG:Ljava/lang/String; = "TextCustomizationImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mContext:Landroid/content/Context;

    .line 33
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private stringArrayToFloatList([Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 94
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 96
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 97
    :goto_a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 98
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    .line 99
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_20
    return-object p1
.end method


# virtual methods
.method public getAvailableFontSizeValues()Ljava/util/List;
    .registers 4

    .line 77
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_c

    .line 78
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 81
    :cond_c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 82
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 83
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAvailableFontSizeValues()[Ljava/lang/String;

    move-result-object v2

    .line 82
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->stringArrayToFloatList([Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 84
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0
.end method

.method public setBoldTextState(Z)V
    .registers 5

    .line 45
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 48
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mContext:Landroid/content/Context;

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "font_weight_adjustment"

    if-eqz p1, :cond_11

    const/16 p1, 0x12c

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    .line 48
    :goto_12
    invoke-static {p0, v2, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_15} :catch_16

    goto :goto_1e

    :catch_16
    move-exception p0

    .line 53
    sget-object p1, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->TAG:Ljava/lang/String;

    const-string v2, "Error applying bold text configuration"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public setFontSize(F)V
    .registers 5

    .line 38
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 39
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "font_scale"

    invoke-static {p0, v2, p1}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    .line 40
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public setHighContrastTextState(Z)V
    .registers 5

    .line 61
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 64
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->mContext:Landroid/content/Context;

    .line 65
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "high_text_contrast_enabled"

    .line 64
    invoke-static {p0, v2, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_f} :catch_10

    goto :goto_18

    :catch_10
    move-exception p0

    .line 69
    sget-object p1, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;->TAG:Ljava/lang/String;

    const-string v2, "Error applying high contrast text configuration"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 72
    :goto_18
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method
