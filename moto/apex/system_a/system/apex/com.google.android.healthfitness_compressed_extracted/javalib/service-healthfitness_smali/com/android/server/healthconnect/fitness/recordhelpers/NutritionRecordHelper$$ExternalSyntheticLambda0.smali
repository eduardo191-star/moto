.class public final synthetic Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;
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
    iput p1, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;->$r8$classId:I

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
    iget p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;->$r8$classId:I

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
    packed-switch p0, :pswitch_data_86

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setManganese(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_11
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSugar(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_15
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setFolicAcid(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_19
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setTransFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :pswitch_1d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminA(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :pswitch_21
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setIron(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_25
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPantothenicAcid(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :pswitch_29
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setChloride(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :pswitch_2d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMonounsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :pswitch_31
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setFolate(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_35
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSodium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :pswitch_39
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :pswitch_3d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPolyunsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :pswitch_41
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminK(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :pswitch_45
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setTotalCarbohydrate(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :pswitch_49
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setThiamin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :pswitch_4d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMagnesium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :pswitch_51
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setNiacin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :pswitch_55
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setProtein(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :pswitch_59
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminD(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 91
    .line 92
    .line 93
    return-void

    .line 94
    :pswitch_5d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setBiotin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 95
    .line 96
    .line 97
    return-void

    .line 98
    :pswitch_61
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminE(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :pswitch_65
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminC(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 103
    .line 104
    .line 105
    return-void

    .line 106
    :pswitch_69
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCalcium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 107
    .line 108
    .line 109
    return-void

    .line 110
    :pswitch_6d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setTotalFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 111
    .line 112
    .line 113
    return-void

    .line 114
    :pswitch_71
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setChromium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 115
    .line 116
    .line 117
    return-void

    .line 118
    :pswitch_75
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPhosphorus(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :pswitch_79
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPotassium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :pswitch_7d
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMolybdenum(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 127
    .line 128
    .line 129
    return-void

    .line 130
    :pswitch_81
    invoke-virtual {p1, v0, v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setUnsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 131
    .line 132
    .line 133
    return-void

    .line 134
    nop

    .line 135
    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_81
        :pswitch_7d
        :pswitch_79
        :pswitch_75
        :pswitch_71
        :pswitch_6d
        :pswitch_69
        :pswitch_65
        :pswitch_61
        :pswitch_5d
        :pswitch_59
        :pswitch_55
        :pswitch_51
        :pswitch_4d
        :pswitch_49
        :pswitch_45
        :pswitch_41
        :pswitch_3d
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
