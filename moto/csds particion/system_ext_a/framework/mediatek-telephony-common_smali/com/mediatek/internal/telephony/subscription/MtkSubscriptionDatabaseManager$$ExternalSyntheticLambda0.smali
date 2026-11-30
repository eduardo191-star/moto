.class public final synthetic Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final whitelist test-api apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    check-cast p1, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    check-cast p2, Ljava/lang/Integer;

    invoke-static {p1, p2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->lambda$setEnhancedVonrShowUiEnabled$0(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;Ljava/lang/Integer;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object p1

    return-object p1
.end method
