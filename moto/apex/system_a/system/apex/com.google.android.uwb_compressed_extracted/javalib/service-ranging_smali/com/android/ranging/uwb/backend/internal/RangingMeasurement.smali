.class public Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;
.super Ljava/lang/Object;
.source "RangingMeasurement.java"


# instance fields
.field private final mConfidence:I

.field private final mValid:Z

.field private final mValue:F


# direct methods
.method public constructor <init>(IFZ)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->mConfidence:I

    .line 30
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->mValue:F

    .line 31
    iput-boolean p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->mValid:Z

    return-void
.end method


# virtual methods
.method public getConfidence()I
    .registers 1

    .line 37
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->mConfidence:I

    return p0
.end method

.method public getValue()F
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->mValue:F

    return p0
.end method
