.class public final Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "NutritionRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x8
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/NutritionRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mBiotin:Ljava/lang/Double;

.field private blacklist mCaffeine:Ljava/lang/Double;

.field private blacklist mCalcium:Ljava/lang/Double;

.field private blacklist mChloride:Ljava/lang/Double;

.field private blacklist mCholesterol:Ljava/lang/Double;

.field private blacklist mChromium:Ljava/lang/Double;

.field private blacklist mCopper:Ljava/lang/Double;

.field private blacklist mDietaryFiber:Ljava/lang/Double;

.field private blacklist mEnergy:Ljava/lang/Double;

.field private blacklist mEnergyFromFat:Ljava/lang/Double;

.field private blacklist mFolate:Ljava/lang/Double;

.field private blacklist mFolicAcid:Ljava/lang/Double;

.field private blacklist mIodine:Ljava/lang/Double;

.field private blacklist mIron:Ljava/lang/Double;

.field private blacklist mMagnesium:Ljava/lang/Double;

.field private blacklist mManganese:Ljava/lang/Double;

.field private blacklist mMealName:Ljava/lang/String;

.field private blacklist mMealType:I

.field private blacklist mMolybdenum:Ljava/lang/Double;

.field private blacklist mMonounsaturatedFat:Ljava/lang/Double;

.field private blacklist mNiacin:Ljava/lang/Double;

.field private blacklist mPantothenicAcid:Ljava/lang/Double;

.field private blacklist mPhosphorus:Ljava/lang/Double;

.field private blacklist mPolyunsaturatedFat:Ljava/lang/Double;

.field private blacklist mPotassium:Ljava/lang/Double;

.field private blacklist mProtein:Ljava/lang/Double;

.field private blacklist mRiboflavin:Ljava/lang/Double;

.field private blacklist mSaturatedFat:Ljava/lang/Double;

.field private blacklist mSelenium:Ljava/lang/Double;

.field private blacklist mSodium:Ljava/lang/Double;

.field private blacklist mSugar:Ljava/lang/Double;

.field private blacklist mThiamin:Ljava/lang/Double;

.field private blacklist mTotalCarbohydrate:Ljava/lang/Double;

.field private blacklist mTotalFat:Ljava/lang/Double;

.field private blacklist mTransFat:Ljava/lang/Double;

.field private blacklist mUnsaturatedFat:Ljava/lang/Double;

.field private blacklist mVitaminA:Ljava/lang/Double;

.field private blacklist mVitaminB12:Ljava/lang/Double;

.field private blacklist mVitaminB6:Ljava/lang/Double;

.field private blacklist mVitaminC:Ljava/lang/Double;

.field private blacklist mVitaminD:Ljava/lang/Double;

.field private blacklist mVitaminE:Ljava/lang/Double;

.field private blacklist mVitaminK:Ljava/lang/Double;

.field private blacklist mZinc:Ljava/lang/Double;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 84
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealType:I

    .line 85
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 88
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealType:I

    .line 89
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mUnsaturatedFat:Ljava/lang/Double;

    .line 90
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPotassium:Ljava/lang/Double;

    .line 91
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mThiamin:Ljava/lang/Double;

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealType:I

    .line 93
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTransFat:Ljava/lang/Double;

    .line 94
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mManganese:Ljava/lang/Double;

    .line 95
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergyFromFat:Ljava/lang/Double;

    .line 96
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCaffeine:Ljava/lang/Double;

    .line 97
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mDietaryFiber:Ljava/lang/Double;

    .line 98
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSelenium:Ljava/lang/Double;

    .line 99
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB6:Ljava/lang/Double;

    .line 100
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mProtein:Ljava/lang/Double;

    .line 101
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChloride:Ljava/lang/Double;

    .line 102
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCholesterol:Ljava/lang/Double;

    .line 103
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCopper:Ljava/lang/Double;

    .line 104
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIodine:Ljava/lang/Double;

    .line 105
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB12:Ljava/lang/Double;

    .line 106
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mZinc:Ljava/lang/Double;

    .line 107
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mRiboflavin:Ljava/lang/Double;

    .line 108
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergy:Ljava/lang/Double;

    .line 109
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMolybdenum:Ljava/lang/Double;

    .line 110
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPhosphorus:Ljava/lang/Double;

    .line 111
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChromium:Ljava/lang/Double;

    .line 112
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalFat:Ljava/lang/Double;

    .line 113
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCalcium:Ljava/lang/Double;

    .line 114
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminC:Ljava/lang/Double;

    .line 115
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminE:Ljava/lang/Double;

    .line 116
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mBiotin:Ljava/lang/Double;

    .line 117
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminD:Ljava/lang/Double;

    .line 118
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mNiacin:Ljava/lang/Double;

    .line 119
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMagnesium:Ljava/lang/Double;

    .line 120
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalCarbohydrate:Ljava/lang/Double;

    .line 121
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminK:Ljava/lang/Double;

    .line 122
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPolyunsaturatedFat:Ljava/lang/Double;

    .line 123
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSaturatedFat:Ljava/lang/Double;

    .line 124
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSodium:Ljava/lang/Double;

    .line 125
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolate:Ljava/lang/Double;

    .line 126
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMonounsaturatedFat:Ljava/lang/Double;

    .line 127
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPantothenicAcid:Ljava/lang/Double;

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealName:Ljava/lang/String;

    .line 129
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIron:Ljava/lang/Double;

    .line 130
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminA:Ljava/lang/Double;

    .line 131
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolicAcid:Ljava/lang/Double;

    .line 132
    const-class v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSugar:Ljava/lang/Double;

    .line 133
    return-void
.end method


# virtual methods
.method public blacklist getBiotin()Ljava/lang/Double;
    .registers 2

    .line 461
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mBiotin:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getCaffeine()Ljava/lang/Double;
    .registers 2

    .line 221
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCaffeine:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getCalcium()Ljava/lang/Double;
    .registers 2

    .line 425
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCalcium:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getChloride()Ljava/lang/Double;
    .registers 2

    .line 281
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChloride:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getCholesterol()Ljava/lang/Double;
    .registers 2

    .line 293
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCholesterol:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getChromium()Ljava/lang/Double;
    .registers 2

    .line 401
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChromium:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getCopper()Ljava/lang/Double;
    .registers 2

    .line 305
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCopper:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getDietaryFiber()Ljava/lang/Double;
    .registers 2

    .line 233
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mDietaryFiber:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getEnergy()Ljava/lang/Double;
    .registers 2

    .line 365
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergy:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getEnergyFromFat()Ljava/lang/Double;
    .registers 2

    .line 209
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergyFromFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getFolate()Ljava/lang/Double;
    .registers 2

    .line 569
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolate:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getFolicAcid()Ljava/lang/Double;
    .registers 2

    .line 641
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolicAcid:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getIodine()Ljava/lang/Double;
    .registers 2

    .line 317
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIodine:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getIron()Ljava/lang/Double;
    .registers 2

    .line 617
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIron:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getMagnesium()Ljava/lang/Double;
    .registers 2

    .line 497
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMagnesium:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getManganese()Ljava/lang/Double;
    .registers 2

    .line 197
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mManganese:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getMealName()Ljava/lang/String;
    .registers 2

    .line 605
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMealType()I
    .registers 2

    .line 173
    iget v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealType:I

    return v0
.end method

.method public blacklist getMolybdenum()Ljava/lang/Double;
    .registers 2

    .line 377
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMolybdenum:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getMonounsaturatedFat()Ljava/lang/Double;
    .registers 2

    .line 581
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMonounsaturatedFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getNiacin()Ljava/lang/Double;
    .registers 2

    .line 485
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mNiacin:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getPantothenicAcid()Ljava/lang/Double;
    .registers 2

    .line 593
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPantothenicAcid:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getPhosphorus()Ljava/lang/Double;
    .registers 2

    .line 389
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPhosphorus:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getPolyunsaturatedFat()Ljava/lang/Double;
    .registers 2

    .line 533
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPolyunsaturatedFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getPotassium()Ljava/lang/Double;
    .registers 2

    .line 149
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPotassium:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getProtein()Ljava/lang/Double;
    .registers 2

    .line 269
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mProtein:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getRiboflavin()Ljava/lang/Double;
    .registers 2

    .line 353
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mRiboflavin:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getSaturatedFat()Ljava/lang/Double;
    .registers 2

    .line 545
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSaturatedFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getSelenium()Ljava/lang/Double;
    .registers 2

    .line 245
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSelenium:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getSodium()Ljava/lang/Double;
    .registers 2

    .line 557
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSodium:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getSugar()Ljava/lang/Double;
    .registers 2

    .line 653
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSugar:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getThiamin()Ljava/lang/Double;
    .registers 2

    .line 161
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mThiamin:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getTotalCarbohydrate()Ljava/lang/Double;
    .registers 2

    .line 509
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalCarbohydrate:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getTotalFat()Ljava/lang/Double;
    .registers 2

    .line 413
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getTransFat()Ljava/lang/Double;
    .registers 2

    .line 185
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTransFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getUnsaturatedFat()Ljava/lang/Double;
    .registers 2

    .line 137
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mUnsaturatedFat:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminA()Ljava/lang/Double;
    .registers 2

    .line 629
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminA:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminB12()Ljava/lang/Double;
    .registers 2

    .line 329
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB12:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminB6()Ljava/lang/Double;
    .registers 2

    .line 257
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB6:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminC()Ljava/lang/Double;
    .registers 2

    .line 437
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminC:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminD()Ljava/lang/Double;
    .registers 2

    .line 473
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminD:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminE()Ljava/lang/Double;
    .registers 2

    .line 449
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminE:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getVitaminK()Ljava/lang/Double;
    .registers 2

    .line 521
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminK:Ljava/lang/Double;

    return-object v0
.end method

.method public blacklist getZinc()Ljava/lang/Double;
    .registers 2

    .line 341
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mZinc:Ljava/lang/Double;

    return-object v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 808
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mUnsaturatedFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 809
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPotassium:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 810
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mThiamin:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 811
    iget v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 812
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTransFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 813
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mManganese:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 814
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergyFromFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 815
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCaffeine:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 816
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mDietaryFiber:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 817
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSelenium:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 818
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB6:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 819
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mProtein:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 820
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChloride:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 821
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCholesterol:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 822
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCopper:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 823
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIodine:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 824
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB12:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 825
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mZinc:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 826
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mRiboflavin:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 827
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergy:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 828
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMolybdenum:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 829
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPhosphorus:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 830
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChromium:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 831
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 832
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCalcium:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 833
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminC:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 834
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminE:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 835
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mBiotin:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 836
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminD:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 837
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mNiacin:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 838
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMagnesium:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 839
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalCarbohydrate:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 840
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminK:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 841
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPolyunsaturatedFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 842
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSaturatedFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 843
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSodium:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 844
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolate:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 845
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMonounsaturatedFat:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 846
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPantothenicAcid:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 847
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 848
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIron:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 849
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminA:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 850
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolicAcid:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 851
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSugar:Ljava/lang/Double;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 852
    return-void
.end method

.method public blacklist setBiotin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "biotin"    # D

    .line 467
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mBiotin:Ljava/lang/Double;

    .line 468
    return-object p0
.end method

.method public blacklist setCaffeine(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "caffeine"    # D

    .line 227
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCaffeine:Ljava/lang/Double;

    .line 228
    return-object p0
.end method

.method public blacklist setCalcium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "calcium"    # D

    .line 431
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCalcium:Ljava/lang/Double;

    .line 432
    return-object p0
.end method

.method public blacklist setChloride(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "chloride"    # D

    .line 287
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChloride:Ljava/lang/Double;

    .line 288
    return-object p0
.end method

.method public blacklist setCholesterol(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "cholesterol"    # D

    .line 299
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCholesterol:Ljava/lang/Double;

    .line 300
    return-object p0
.end method

.method public blacklist setChromium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "chromium"    # D

    .line 407
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mChromium:Ljava/lang/Double;

    .line 408
    return-object p0
.end method

.method public blacklist setCopper(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "copper"    # D

    .line 311
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mCopper:Ljava/lang/Double;

    .line 312
    return-object p0
.end method

.method public blacklist setDietaryFiber(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "dietaryFiber"    # D

    .line 239
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mDietaryFiber:Ljava/lang/Double;

    .line 240
    return-object p0
.end method

.method public blacklist setEnergy(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "energy"    # D

    .line 371
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergy:Ljava/lang/Double;

    .line 372
    return-object p0
.end method

.method public blacklist setEnergyFromFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "energyFromFat"    # D

    .line 215
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mEnergyFromFat:Ljava/lang/Double;

    .line 216
    return-object p0
.end method

.method public blacklist setFolate(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "folate"    # D

    .line 575
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolate:Ljava/lang/Double;

    .line 576
    return-object p0
.end method

.method public blacklist setFolicAcid(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "folicAcid"    # D

    .line 647
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mFolicAcid:Ljava/lang/Double;

    .line 648
    return-object p0
.end method

.method public blacklist setIodine(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "iodine"    # D

    .line 323
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIodine:Ljava/lang/Double;

    .line 324
    return-object p0
.end method

.method public blacklist setIron(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "iron"    # D

    .line 623
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mIron:Ljava/lang/Double;

    .line 624
    return-object p0
.end method

.method public blacklist setMagnesium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "magnesium"    # D

    .line 503
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMagnesium:Ljava/lang/Double;

    .line 504
    return-object p0
.end method

.method public blacklist setManganese(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "manganese"    # D

    .line 203
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mManganese:Ljava/lang/Double;

    .line 204
    return-object p0
.end method

.method public blacklist setMealName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 2
    .param p1, "mealName"    # Ljava/lang/String;

    .line 611
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealName:Ljava/lang/String;

    .line 612
    return-object p0
.end method

.method public blacklist setMealType(I)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 2
    .param p1, "mealType"    # I

    .line 179
    iput p1, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMealType:I

    .line 180
    return-object p0
.end method

.method public blacklist setMolybdenum(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "molybdenum"    # D

    .line 383
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMolybdenum:Ljava/lang/Double;

    .line 384
    return-object p0
.end method

.method public blacklist setMonounsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "monounsaturatedFat"    # D

    .line 587
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mMonounsaturatedFat:Ljava/lang/Double;

    .line 588
    return-object p0
.end method

.method public blacklist setNiacin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "niacin"    # D

    .line 491
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mNiacin:Ljava/lang/Double;

    .line 492
    return-object p0
.end method

.method public blacklist setPantothenicAcid(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "pantothenicAcid"    # D

    .line 599
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPantothenicAcid:Ljava/lang/Double;

    .line 600
    return-object p0
.end method

.method public blacklist setPhosphorus(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "phosphorus"    # D

    .line 395
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPhosphorus:Ljava/lang/Double;

    .line 396
    return-object p0
.end method

.method public blacklist setPolyunsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "polyunsaturatedFat"    # D

    .line 539
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPolyunsaturatedFat:Ljava/lang/Double;

    .line 540
    return-object p0
.end method

.method public blacklist setPotassium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "potassium"    # D

    .line 155
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mPotassium:Ljava/lang/Double;

    .line 156
    return-object p0
.end method

.method public blacklist setProtein(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "protein"    # D

    .line 275
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mProtein:Ljava/lang/Double;

    .line 276
    return-object p0
.end method

.method public blacklist setRiboflavin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "riboflavin"    # D

    .line 359
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mRiboflavin:Ljava/lang/Double;

    .line 360
    return-object p0
.end method

.method public blacklist setSaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "saturatedFat"    # D

    .line 551
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSaturatedFat:Ljava/lang/Double;

    .line 552
    return-object p0
.end method

.method public blacklist setSelenium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "selenium"    # D

    .line 251
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSelenium:Ljava/lang/Double;

    .line 252
    return-object p0
.end method

.method public blacklist setSodium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "sodium"    # D

    .line 563
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSodium:Ljava/lang/Double;

    .line 564
    return-object p0
.end method

.method public blacklist setSugar(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "sugar"    # D

    .line 659
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mSugar:Ljava/lang/Double;

    .line 660
    return-object p0
.end method

.method public blacklist setThiamin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "thiamin"    # D

    .line 167
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mThiamin:Ljava/lang/Double;

    .line 168
    return-object p0
.end method

.method public blacklist setTotalCarbohydrate(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "totalCarbohydrate"    # D

    .line 515
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalCarbohydrate:Ljava/lang/Double;

    .line 516
    return-object p0
.end method

.method public blacklist setTotalFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "totalFat"    # D

    .line 419
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTotalFat:Ljava/lang/Double;

    .line 420
    return-object p0
.end method

.method public blacklist setTransFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "transFat"    # D

    .line 191
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mTransFat:Ljava/lang/Double;

    .line 192
    return-object p0
.end method

.method public blacklist setUnsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "unsaturatedFat"    # D

    .line 143
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mUnsaturatedFat:Ljava/lang/Double;

    .line 144
    return-object p0
.end method

.method public blacklist setVitaminA(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminA"    # D

    .line 635
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminA:Ljava/lang/Double;

    .line 636
    return-object p0
.end method

.method public blacklist setVitaminB12(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminB12"    # D

    .line 335
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB12:Ljava/lang/Double;

    .line 336
    return-object p0
.end method

.method public blacklist setVitaminB6(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminB6"    # D

    .line 263
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminB6:Ljava/lang/Double;

    .line 264
    return-object p0
.end method

.method public blacklist setVitaminC(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminC"    # D

    .line 443
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminC:Ljava/lang/Double;

    .line 444
    return-object p0
.end method

.method public blacklist setVitaminD(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminD"    # D

    .line 479
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminD:Ljava/lang/Double;

    .line 480
    return-object p0
.end method

.method public blacklist setVitaminE(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminE"    # D

    .line 455
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminE:Ljava/lang/Double;

    .line 456
    return-object p0
.end method

.method public blacklist setVitaminK(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "vitaminK"    # D

    .line 527
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mVitaminK:Ljava/lang/Double;

    .line 528
    return-object p0
.end method

.method public blacklist setZinc(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;
    .registers 4
    .param p1, "zinc"    # D

    .line 347
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->mZinc:Ljava/lang/Double;

    .line 348
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/NutritionRecord;
    .registers 5

    .line 666
    new-instance v0, Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 667
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/NutritionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;)V

    .line 668
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealType()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setMealType(I)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    move-result-object v0

    .line 669
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    move-result-object v0

    .line 670
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    move-result-object v0

    .line 671
    .local v0, "builder":Landroid/health/connect/datatypes/NutritionRecord$Builder;
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getUnsaturatedFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_3e

    .line 672
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getUnsaturatedFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setUnsaturatedFat(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 674
    :cond_3e
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPotassium()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_53

    .line 675
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPotassium()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setPotassium(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 677
    :cond_53
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getThiamin()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_68

    .line 678
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getThiamin()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setThiamin(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 680
    :cond_68
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTransFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_7d

    .line 681
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTransFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setTransFat(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 683
    :cond_7d
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getManganese()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_92

    .line 684
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getManganese()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setManganese(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 686
    :cond_92
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergyFromFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_a7

    .line 687
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergyFromFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setEnergyFromFat(Landroid/health/connect/datatypes/units/Energy;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 689
    :cond_a7
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCaffeine()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_bc

    .line 690
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCaffeine()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setCaffeine(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 692
    :cond_bc
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getDietaryFiber()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_d1

    .line 693
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getDietaryFiber()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setDietaryFiber(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 695
    :cond_d1
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSelenium()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_e6

    .line 696
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSelenium()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setSelenium(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 698
    :cond_e6
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB6()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_fb

    .line 699
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB6()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminB6(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 701
    :cond_fb
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getProtein()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_110

    .line 702
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getProtein()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setProtein(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 704
    :cond_110
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChloride()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_125

    .line 705
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChloride()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setChloride(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 707
    :cond_125
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCholesterol()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_13a

    .line 708
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCholesterol()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setCholesterol(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 710
    :cond_13a
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCopper()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_14f

    .line 711
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCopper()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setCopper(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 713
    :cond_14f
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIodine()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_164

    .line 714
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIodine()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setIodine(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 716
    :cond_164
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB12()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_179

    .line 717
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB12()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminB12(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 719
    :cond_179
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getZinc()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_18e

    .line 720
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getZinc()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setZinc(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 722
    :cond_18e
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getRiboflavin()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_1a3

    .line 723
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getRiboflavin()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setRiboflavin(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 725
    :cond_1a3
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergy()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_1b8

    .line 726
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergy()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setEnergy(Landroid/health/connect/datatypes/units/Energy;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 728
    :cond_1b8
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMolybdenum()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_1cd

    .line 729
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMolybdenum()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setMolybdenum(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 731
    :cond_1cd
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPhosphorus()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_1e2

    .line 732
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPhosphorus()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setPhosphorus(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 734
    :cond_1e2
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChromium()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_1f7

    .line 735
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChromium()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setChromium(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 737
    :cond_1f7
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_20c

    .line 738
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setTotalFat(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 740
    :cond_20c
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCalcium()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_221

    .line 741
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCalcium()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setCalcium(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 743
    :cond_221
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminC()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_236

    .line 744
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminC()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminC(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 746
    :cond_236
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminE()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_24b

    .line 747
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminE()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminE(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 749
    :cond_24b
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getBiotin()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_260

    .line 750
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getBiotin()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setBiotin(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 752
    :cond_260
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminD()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_275

    .line 753
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminD()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminD(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 755
    :cond_275
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getNiacin()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_28a

    .line 756
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getNiacin()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setNiacin(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 758
    :cond_28a
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMagnesium()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_29f

    .line 759
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMagnesium()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setMagnesium(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 761
    :cond_29f
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalCarbohydrate()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_2b4

    .line 762
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalCarbohydrate()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setTotalCarbohydrate(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 764
    :cond_2b4
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminK()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_2c9

    .line 765
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminK()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminK(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 767
    :cond_2c9
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPolyunsaturatedFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_2de

    .line 768
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPolyunsaturatedFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setPolyunsaturatedFat(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 770
    :cond_2de
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSaturatedFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_2f3

    .line 771
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSaturatedFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setSaturatedFat(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 773
    :cond_2f3
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSodium()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_308

    .line 774
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSodium()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setSodium(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 776
    :cond_308
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolate()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_31d

    .line 777
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolate()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setFolate(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 779
    :cond_31d
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMonounsaturatedFat()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_332

    .line 780
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMonounsaturatedFat()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setMonounsaturatedFat(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 782
    :cond_332
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPantothenicAcid()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_347

    .line 783
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPantothenicAcid()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setPantothenicAcid(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 785
    :cond_347
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIron()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_35c

    .line 786
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIron()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setIron(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 788
    :cond_35c
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminA()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_371

    .line 789
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminA()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setVitaminA(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 791
    :cond_371
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolicAcid()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_386

    .line 792
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolicAcid()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setFolicAcid(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 794
    :cond_386
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSugar()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_39b

    .line 795
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSugar()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setSugar(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 799
    :cond_39b
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealName()Ljava/lang/String;

    move-result-object v1

    .line 800
    .local v1, "mealName":Ljava/lang/String;
    if-eqz v1, :cond_3a4

    .line 801
    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->setMealName(Ljava/lang/String;)Landroid/health/connect/datatypes/NutritionRecord$Builder;

    .line 803
    :cond_3a4
    invoke-virtual {v0}, Landroid/health/connect/datatypes/NutritionRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/NutritionRecord;

    move-result-object v2

    return-object v2
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 34
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/NutritionRecord;

    move-result-object v0

    return-object v0
.end method
