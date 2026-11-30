.class public abstract Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;
.super Lcom/android/internal/widget/remotecompose/core/PaintOperation;
.source "DrawBase4.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/VariableSupport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;
    }
.end annotation


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;


# instance fields
.field protected blacklist mName:Ljava/lang/String;

.field blacklist mX1:F

.field blacklist mX1Value:F

.field blacklist mX2:F

.field blacklist mX2Value:F

.field blacklist mY1:F

.field blacklist mY1Value:F

.field blacklist mY2:F

.field blacklist mY2Value:F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$1;

    const/16 v1, 0x2a

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FFFF)V
    .registers 6
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 57
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/PaintOperation;-><init>()V

    .line 43
    const-string v0, "DrawRectBase"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mName:Ljava/lang/String;

    .line 58
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    .line 59
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    .line 60
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    .line 61
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    .line 63
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1:F

    .line 64
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1:F

    .line 65
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2:F

    .line 66
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2:F

    .line 67
    return-void
.end method


# virtual methods
.method public blacklist registerListening(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 3
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 83
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 84
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 86
    :cond_11
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 87
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 89
    :cond_22
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 90
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 92
    :cond_33
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 93
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 95
    :cond_44
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1:F

    invoke-static {v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(FF)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1:F

    invoke-static {v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(FF)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2:F

    .line 105
    invoke-static {v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(FF)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2:F

    invoke-static {v1, v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(FF)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 104
    return-object v0
.end method

.method public blacklist updateVariables(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 3
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 71
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 72
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_15

    :cond_13
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1Value:F

    :goto_15
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1:F

    .line 73
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 74
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_2c

    :cond_2a
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1Value:F

    :goto_2c
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1:F

    .line 75
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 76
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_43

    :cond_41
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2Value:F

    :goto_43
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2:F

    .line 77
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 78
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_5a

    :cond_58
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2Value:F

    :goto_5a
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2:F

    .line 79
    return-void
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 8
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 99
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX1:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY1:F

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mX2:F

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;->mY2:F

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V

    .line 100
    return-void
.end method
