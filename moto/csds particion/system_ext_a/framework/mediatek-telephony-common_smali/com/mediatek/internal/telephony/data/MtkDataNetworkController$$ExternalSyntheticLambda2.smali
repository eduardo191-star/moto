.class public final synthetic Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic blacklist f$0:Lcom/android/internal/telephony/data/TelephonyNetworkRequest;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda2;->f$0:Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda2;->f$0:Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->lambda$onRemoveNetworkRequest$0(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p1

    return p1
.end method
