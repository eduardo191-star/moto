.class public final synthetic Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/internal/util/function/TriConsumer;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final blacklist accept(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    check-cast p1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p1, p2, p3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->$r8$lambda$Vh0qWuPB-3hWw9ydJb1wiKx9nLg(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;II)V

    return-void
.end method
