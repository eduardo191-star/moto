.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;
.super Ljava/lang/Object;
.source "FiraHybridSessionControleeConfig.java"


# instance fields
.field private mNumberOfPhases:I

.field private final mPhaseList:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->mPhaseList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addPhaseList(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;
    .registers 3

    .line 141
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->mPhaseList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->mPhaseList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_13

    .line 149
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->mNumberOfPhases:I

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->mPhaseList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;-><init>(ILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$1;)V

    return-object v0

    .line 147
    :cond_13
    const-string p0, "No hybrid session phase list have been set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setNumberOfPhases(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;
    .registers 2

    .line 135
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->mNumberOfPhases:I

    return-object p0
.end method
