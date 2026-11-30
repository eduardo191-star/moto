.class public Lcom/android/server/nearby/managers/MergedDiscoveryRequest;
.super Ljava/lang/Object;
.source "MergedDiscoveryRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
    }
.end annotation


# static fields
.field private static final EMPTY_REQUEST:Lcom/android/server/nearby/managers/MergedDiscoveryRequest;


# instance fields
.field private final mActions:Ljava/util/Set;

.field private final mMediums:Ljava/util/Set;

.field private final mScanFilters:Ljava/util/Set;

.field private final mScanMode:I

.field private final mScanTypes:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 32
    new-instance v0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    .line 34
    invoke-static {}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->of()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v2

    .line 35
    invoke-static {}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->of()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v3

    .line 36
    invoke-static {}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->of()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v4

    .line 37
    invoke-static {}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->of()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object v5

    const/4 v1, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;-><init>(ILjava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    sput-object v0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->EMPTY_REQUEST:Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    return-void
.end method

.method private constructor <init>(ILjava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 6

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput p1, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mScanMode:I

    .line 48
    iput-object p2, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mScanTypes:Ljava/util/Set;

    .line 49
    iput-object p3, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mActions:Ljava/util/Set;

    .line 50
    iput-object p4, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mScanFilters:Ljava/util/Set;

    .line 51
    iput-object p5, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mMediums:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(ILjava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lcom/android/server/nearby/managers/MergedDiscoveryRequest-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;-><init>(ILjava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method


# virtual methods
.method public getMediums()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mMediums:Ljava/util/Set;

    invoke-static {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public getScanFilters()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mScanFilters:Ljava/util/Set;

    invoke-static {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public final getScanMode()I
    .registers 1

    .line 70
    iget p0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mScanMode:I

    return p0
.end method

.method public getScanTypes()Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 75
    iget-object p0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;->mScanTypes:Ljava/util/Set;

    invoke-static {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/server/nearby/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method
