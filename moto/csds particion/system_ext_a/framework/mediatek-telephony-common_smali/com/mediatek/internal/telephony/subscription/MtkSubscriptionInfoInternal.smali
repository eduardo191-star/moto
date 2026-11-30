.class public Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;
.super Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
.source "MtkSubscriptionInfoInternal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mIsEnhancedVonrShowUiEnabled:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmIsEnhancedVonrShowUiEnabled(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->mIsEnhancedVonrShowUiEnabled:I

    return p0
.end method

.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;)V
    .registers 3
    .param p1, "builder"    # Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;

    .line 52
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;)V

    .line 53
    invoke-static {p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->-$$Nest$fgetmIsEnhancedVonrShowUiEnabled(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->mIsEnhancedVonrShowUiEnabled:I

    .line 54
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;-><init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 71
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 72
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_24

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_24

    .line 73
    :cond_12
    move-object v2, p1

    check-cast v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;

    .line 74
    .local v2, "that":Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;
    iget v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->mIsEnhancedVonrShowUiEnabled:I

    iget v4, v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->mIsEnhancedVonrShowUiEnabled:I

    if-ne v3, v4, :cond_22

    invoke-super {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    goto :goto_23

    :cond_22
    move v0, v1

    :goto_23
    return v0

    .line 72
    .end local v2    # "that":Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;
    :cond_24
    :goto_24
    return v1
.end method

.method public blacklist getEnhancedVonrShowUiEnabled()I
    .registers 2

    .line 60
    iget v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->mIsEnhancedVonrShowUiEnabled:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MtkSubscriptionInfoInternal: isEnhancedVonrShowUiEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;->mIsEnhancedVonrShowUiEnabled:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 66
    invoke-super {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    return-object v0
.end method
