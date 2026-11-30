.class public Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
.super Ljava/lang/Object;
.source "MergedDiscoveryRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/managers/MergedDiscoveryRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mActions:Ljava/util/Set;

.field private final mMediums:Ljava/util/Set;

.field private final mScanFilters:Ljava/util/Set;

.field private mScanMode:I

.field private final mScanTypes:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 113
    iput v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanMode:I

    .line 114
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanTypes:Ljava/util/Set;

    .line 115
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mActions:Ljava/util/Set;

    .line 116
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanFilters:Ljava/util/Set;

    .line 117
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mMediums:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public addActions(Ljava/util/Collection;)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
    .registers 3

    .line 138
    iget-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mActions:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public addMedium(I)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
    .registers 3

    .line 152
    iget-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mMediums:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addScanFilters(Ljava/util/Collection;)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
    .registers 3

    .line 144
    iget-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanFilters:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public addScanType(I)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanTypes:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/server/nearby/managers/MergedDiscoveryRequest;
    .registers 8

    .line 158
    new-instance v0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;

    iget v1, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanMode:I

    iget-object v2, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanTypes:Ljava/util/Set;

    iget-object v3, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mActions:Ljava/util/Set;

    iget-object v4, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanFilters:Ljava/util/Set;

    iget-object v5, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mMediums:Ljava/util/Set;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/nearby/managers/MergedDiscoveryRequest;-><init>(ILjava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lcom/android/server/nearby/managers/MergedDiscoveryRequest-IA;)V

    return-object v0
.end method

.method public setScanMode(I)Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;
    .registers 2

    .line 124
    iput p1, p0, Lcom/android/server/nearby/managers/MergedDiscoveryRequest$Builder;->mScanMode:I

    return-object p0
.end method
