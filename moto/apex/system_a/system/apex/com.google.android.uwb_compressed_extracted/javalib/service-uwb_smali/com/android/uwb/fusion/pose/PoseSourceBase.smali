.class public abstract Lcom/android/uwb/fusion/pose/PoseSourceBase;
.super Ljava/lang/Object;
.source "PoseSourceBase.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field public static MAX_INTERVAL_MS:I = 0x2710

.field public static MIN_INTERVAL_MS:I = 0x10


# instance fields
.field private volatile mPose:Lcom/android/uwb/fusion/math/Pose;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract close()V
.end method

.method public abstract getCapabilities()Ljava/util/EnumSet;
.end method

.method public getPose()Lcom/android/uwb/fusion/math/Pose;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->mPose:Lcom/android/uwb/fusion/math/Pose;

    return-object p0
.end method

.method protected publish(Lcom/android/uwb/fusion/math/Pose;)V
    .registers 2

    .line 99
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    iput-object p1, p0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->mPose:Lcom/android/uwb/fusion/math/Pose;

    return-void
.end method

.method public abstract start()V
.end method
