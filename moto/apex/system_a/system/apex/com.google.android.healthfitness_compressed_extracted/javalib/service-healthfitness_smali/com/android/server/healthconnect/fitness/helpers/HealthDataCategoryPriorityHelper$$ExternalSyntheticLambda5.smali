.class public final synthetic Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Integer;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    check-cast p0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    return-void
.end method
