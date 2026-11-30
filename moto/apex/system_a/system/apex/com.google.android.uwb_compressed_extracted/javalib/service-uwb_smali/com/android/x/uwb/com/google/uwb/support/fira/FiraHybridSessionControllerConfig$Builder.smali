.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;
.super Ljava/lang/Object;
.source "FiraHybridSessionControllerConfig.java"


# instance fields
.field private mNumberOfPhases:I

.field private final mPhaseList:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->mPhaseList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addPhaseList(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;
    .registers 3

    .line 167
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->mPhaseList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->mPhaseList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_13

    .line 175
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->mNumberOfPhases:I

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->mPhaseList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;-><init>(ILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$1;)V

    return-object v0

    .line 173
    :cond_13
    const-string p0, "No hybrid session phase list have been set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setNumberOfPhases(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;
    .registers 2

    .line 161
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->mNumberOfPhases:I

    return-object p0
.end method
