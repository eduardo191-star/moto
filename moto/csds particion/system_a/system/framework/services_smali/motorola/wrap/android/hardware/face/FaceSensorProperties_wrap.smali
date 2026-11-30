.class public Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;
.super Ljava/lang/Object;
.source "FaceSensorProperties_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final STRENGTH_CONVENIENCE:I = 0x0

.field public static final STRENGTH_STRONG:I = 0x2

.field public static final STRENGTH_WEAK:I = 0x1


# instance fields
.field private mSensorProperty:Landroid/hardware/face/FaceSensorProperties;


# direct methods
.method public constructor <init>(Landroid/hardware/face/FaceSensorProperties;)V
    .registers 2
    .param p1, "sensorProperty"    # Landroid/hardware/face/FaceSensorProperties;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;->mSensorProperty:Landroid/hardware/face/FaceSensorProperties;

    .line 42
    return-void
.end method


# virtual methods
.method public getSensorStrength()I
    .registers 2

    .line 49
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;->mSensorProperty:Landroid/hardware/face/FaceSensorProperties;

    invoke-virtual {v0}, Landroid/hardware/face/FaceSensorProperties;->getSensorStrength()I

    move-result v0

    return v0
.end method
