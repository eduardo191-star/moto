.class public final synthetic Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_32

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 7
    .line 8
    iget p0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->f$1:I

    .line 9
    .line 10
    check-cast p1, Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAllInactiveApps()Ljava/util/Map;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    new-instance v3, Ljava/util/HashSet;

    .line 21
    .line 22
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    check-cast v1, Ljava/util/Set;

    .line 30
    .line 31
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    invoke-virtual {v0, p1, p0, v1}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->appendToPriorityList(Ljava/lang/String;IZ)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :pswitch_26
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 40
    .line 41
    iget p0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->f$1:I

    .line 42
    .line 43
    check-cast p1, Ljava/lang/String;

    .line 44
    .line 45
    const/4 v1, 0x1

    .line 46
    invoke-virtual {v0, p1, p0, v1}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->appendToPriorityList(Ljava/lang/String;IZ)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    nop

    .line 51
    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_26
    .end packed-switch
.end method
