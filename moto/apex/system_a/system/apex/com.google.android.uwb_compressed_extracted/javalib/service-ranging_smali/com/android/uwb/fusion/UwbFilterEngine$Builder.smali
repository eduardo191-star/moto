.class public Lcom/android/uwb/fusion/UwbFilterEngine$Builder;
.super Ljava/lang/Object;
.source "UwbFilterEngine.java"


# instance fields
.field private mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

.field private mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

.field private final mPrimers:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mPrimers:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;
    .registers 3

    .line 201
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    iget-object v0, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mPrimers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/uwb/fusion/UwbFilterEngine;
    .registers 5

    .line 211
    new-instance v0, Lcom/android/uwb/fusion/UwbFilterEngine;

    iget-object v1, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mPrimers:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    iget-object p0, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/uwb/fusion/UwbFilterEngine;-><init>(Ljava/util/List;Lcom/android/uwb/fusion/pose/PoseSourceBase;Lcom/android/uwb/fusion/filtering/IPositionFilter;Lcom/android/uwb/fusion/UwbFilterEngine$1;)V

    return-object v0
.end method

.method public setFilter(Lcom/android/uwb/fusion/filtering/IPositionFilter;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;
    .registers 2

    .line 179
    iput-object p1, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    return-object p0
.end method

.method public setPoseSource(Lcom/android/uwb/fusion/pose/PoseSourceBase;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;
    .registers 2

    .line 190
    iput-object p1, p0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    return-object p0
.end method
