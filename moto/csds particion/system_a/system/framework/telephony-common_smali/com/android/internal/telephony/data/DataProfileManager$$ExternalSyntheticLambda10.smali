.class public final synthetic Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic blacklist f$0:Lcom/android/internal/telephony/data/DataProfileManager;

.field public final synthetic blacklist f$1:I

.field public final synthetic blacklist f$2:Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

.field public final synthetic blacklist f$3:Z

.field public final synthetic blacklist f$4:Z


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/android/internal/telephony/data/DataProfileManager;ILcom/android/internal/telephony/data/TelephonyNetworkRequest;ZZ)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/internal/telephony/data/DataProfileManager;

    iput p2, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$1:I

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$2:Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    iput-boolean p4, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$3:Z

    iput-boolean p5, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$4:Z

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/internal/telephony/data/DataProfileManager;

    iget v1, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$1:I

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$2:Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    iget-boolean v3, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$3:Z

    iget-boolean v4, p0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;->f$4:Z

    move-object v5, p1

    check-cast v5, Landroid/telephony/data/DataProfile;

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/data/DataProfileManager;->$r8$lambda$4-ArJddMcmtKWBIwROo95DyqK9o(Lcom/android/internal/telephony/data/DataProfileManager;ILcom/android/internal/telephony/data/TelephonyNetworkRequest;ZZLandroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method
