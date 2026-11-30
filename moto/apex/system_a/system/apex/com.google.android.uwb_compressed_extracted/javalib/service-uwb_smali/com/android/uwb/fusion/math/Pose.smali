.class public Lcom/android/uwb/fusion/math/Pose;
.super Ljava/lang/Object;
.source "Pose.java"


# static fields
.field public static final IDENTITY:Lcom/android/uwb/fusion/math/Pose;


# instance fields
.field public final rotation:Lcom/android/uwb/fusion/math/Quaternion;

.field public final translation:Lcom/android/uwb/fusion/math/Vector3;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 32
    new-instance v0, Lcom/android/uwb/fusion/math/Pose;

    sget-object v1, Lcom/android/uwb/fusion/math/Vector3;->ORIGIN:Lcom/android/uwb/fusion/math/Vector3;

    sget-object v2, Lcom/android/uwb/fusion/math/Quaternion;->IDENTITY:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-direct {v0, v1, v2}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    sput-object v0, Lcom/android/uwb/fusion/math/Pose;->IDENTITY:Lcom/android/uwb/fusion/math/Pose;

    return-void
.end method

.method public constructor <init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/uwb/fusion/math/Pose;->translation:Lcom/android/uwb/fusion/math/Vector3;

    .line 40
    iput-object p2, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    return-void
.end method

.method public static compose(Lcom/android/uwb/fusion/math/Pose;Lcom/android/uwb/fusion/math/Pose;)Lcom/android/uwb/fusion/math/Pose;
    .registers 4

    .line 72
    iget-object v0, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    iget-object v1, p1, Lcom/android/uwb/fusion/math/Pose;->translation:Lcom/android/uwb/fusion/math/Vector3;

    .line 73
    invoke-virtual {v0, v1}, Lcom/android/uwb/fusion/math/Quaternion;->rotateVector(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object v0

    iget-object v1, p0, Lcom/android/uwb/fusion/math/Pose;->translation:Lcom/android/uwb/fusion/math/Vector3;

    .line 74
    invoke-virtual {v0, v1}, Lcom/android/uwb/fusion/math/Vector3;->add(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object v0

    .line 75
    new-instance v1, Lcom/android/uwb/fusion/math/Pose;

    iget-object p0, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    iget-object p1, p1, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-static {p0, p1}, Lcom/android/uwb/fusion/math/Quaternion;->multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    return-object v1
.end method

.method public static fromMatrix(Lcom/android/uwb/fusion/math/Matrix;)Lcom/android/uwb/fusion/math/Pose;
    .registers 6

    .line 84
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget-object v1, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v2, 0xc

    aget v2, v1, v2

    const/16 v3, 0xd

    aget v3, v1, v3

    const/16 v4, 0xe

    aget v1, v1, v4

    invoke-direct {v0, v2, v3, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    .line 85
    invoke-static {p0}, Lcom/android/uwb/fusion/math/Quaternion;->fromMatrix(Lcom/android/uwb/fusion/math/Matrix;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p0

    .line 86
    new-instance v1, Lcom/android/uwb/fusion/math/Pose;

    invoke-direct {v1, v0, p0}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    return-object v1
.end method


# virtual methods
.method public inverted()Lcom/android/uwb/fusion/math/Pose;
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-virtual {v0}, Lcom/android/uwb/fusion/math/Quaternion;->inverted()Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v0

    .line 97
    iget-object p0, p0, Lcom/android/uwb/fusion/math/Pose;->translation:Lcom/android/uwb/fusion/math/Vector3;

    invoke-virtual {v0, p0}, Lcom/android/uwb/fusion/math/Quaternion;->rotateVector(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/uwb/fusion/math/Vector3;->inverted()Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    .line 98
    new-instance v1, Lcom/android/uwb/fusion/math/Pose;

    invoke-direct {v1, p0, v0}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pose T="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/uwb/fusion/math/Pose;->translation:Lcom/android/uwb/fusion/math/Vector3;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " R="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transformPoint(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;
    .registers 3

    .line 107
    iget-object v0, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-virtual {v0, p1}, Lcom/android/uwb/fusion/math/Quaternion;->rotateVector(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p1

    iget-object p0, p0, Lcom/android/uwb/fusion/math/Pose;->translation:Lcom/android/uwb/fusion/math/Vector3;

    invoke-virtual {p1, p0}, Lcom/android/uwb/fusion/math/Vector3;->add(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    return-object p0
.end method
