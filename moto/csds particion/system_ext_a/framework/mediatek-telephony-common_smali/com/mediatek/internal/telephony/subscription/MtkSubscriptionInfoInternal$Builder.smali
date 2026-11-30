.class public Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;
.super Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
.source "MtkSubscriptionInfoInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mIsEnhancedVonrShowUiEnabled:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmIsEnhancedVonrShowUiEnabled(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->mIsEnhancedVonrShowUiEnabled:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 86
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;-><init>()V

    .line 81
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->mIsEnhancedVonrShowUiEnabled:I

    .line 87
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 3
    .param p1, "info"    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    .line 95
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    .line 81
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->mIsEnhancedVonrShowUiEnabled:I

    .line 96
    instance-of v0, p1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;

    if-eqz v0, :cond_13

    .line 97
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->-$$Nest$fgetmIsEnhancedVonrShowUiEnabled(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->mIsEnhancedVonrShowUiEnabled:I

    .line 100
    :cond_13
    return-void
.end method


# virtual methods
.method public blacklist build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 3

    .line 121
    new-instance v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;-><init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal-IA;)V

    return-object v0
.end method

.method public blacklist setEnhancedVonrShowUiEnabled(I)Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;
    .registers 2
    .param p1, "isEnhancedVonrShowUiEnabled"    # I

    .line 110
    iput p1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->mIsEnhancedVonrShowUiEnabled:I

    .line 111
    return-object p0
.end method
