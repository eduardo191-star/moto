.class public final synthetic Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic blacklist f$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda2;->f$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    return-void
.end method


# virtual methods
.method public final whitelist test-api apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda2;->f$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    check-cast p1, Landroid/telephony/data/DataProfile;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->$r8$lambda$ku3VteusQvod_gkP9D-X2TkQ0_8(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
