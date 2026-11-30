.class public Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;
.super Ljava/lang/Exception;
.source "SatelliteManagerWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SatelliteExceptionWrapper"
.end annotation


# instance fields
.field private final mErrorCode:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "errorCode"    # I

    .line 483
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 484
    iput p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;->mErrorCode:I

    .line 485
    return-void
.end method


# virtual methods
.method public getErrorCode()I
    .registers 2

    .line 489
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;->mErrorCode:I

    return v0
.end method
