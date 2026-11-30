.class public abstract Landroid/ranging/RangingConfig;
.super Ljava/lang/Object;
.source "RangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# instance fields
.field private mRangingSessionType:I


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRangingSessionType()I
    .registers 1

    .line 81
    iget p0, p0, Landroid/ranging/RangingConfig;->mRangingSessionType:I

    return p0
.end method

.method protected setRangingSessionType(I)V
    .registers 2

    .line 72
    iput p1, p0, Landroid/ranging/RangingConfig;->mRangingSessionType:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingParams{ mRangingSessionType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/ranging/RangingConfig;->mRangingSessionType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
