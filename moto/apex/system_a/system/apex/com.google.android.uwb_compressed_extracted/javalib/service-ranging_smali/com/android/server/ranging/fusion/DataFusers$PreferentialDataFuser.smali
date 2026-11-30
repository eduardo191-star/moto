.class public Lcom/android/server/ranging/fusion/DataFusers$PreferentialDataFuser;
.super Ljava/lang/Object;
.source "DataFusers.java"

# interfaces
.implements Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;


# instance fields
.field private final mPreferred:Lcom/android/server/ranging/RangingTechnology;


# direct methods
.method public constructor <init>(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 2

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/server/ranging/fusion/DataFusers$PreferentialDataFuser;->mPreferred:Lcom/android/server/ranging/RangingTechnology;

    return-void
.end method


# virtual methods
.method public fuse(Landroid/ranging/RangingData;Ljava/util/Set;)Ljava/util/Optional;
    .registers 4

    .line 70
    iget-object v0, p0, Lcom/android/server/ranging/fusion/DataFusers$PreferentialDataFuser;->mPreferred:Lcom/android/server/ranging/RangingTechnology;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1e

    .line 71
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result p2

    iget-object p0, p0, Lcom/android/server/ranging/fusion/DataFusers$PreferentialDataFuser;->mPreferred:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result p0

    if-ne p2, p0, :cond_19

    .line 72
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 74
    :cond_19
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 77
    :cond_1e
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method
