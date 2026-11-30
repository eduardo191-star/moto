.class public final synthetic Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;->$r8$classId:I

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 4
    .line 5
    check-cast p2, Ljava/lang/Double;

    .line 6
    .line 7
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    packed-switch p0, :pswitch_data_3e

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setEnergy(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_11
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setRiboflavin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_15
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setZinc(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_19
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminB12(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :pswitch_1d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setIodine(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :pswitch_21
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCopper(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_25
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminB6(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :pswitch_29
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSelenium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :pswitch_2d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setDietaryFiber(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :pswitch_31
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCaffeine(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_35
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setEnergyFromFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :pswitch_39
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCholesterol(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    nop

    .line 63
    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_39
        :pswitch_35
        :pswitch_31
        :pswitch_2d
        :pswitch_29
        :pswitch_25
        :pswitch_21
        :pswitch_1d
        :pswitch_19
        :pswitch_15
        :pswitch_11
    .end packed-switch
.end method
