.class public abstract Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;
.super Lcom/android/internal/widget/remotecompose/core/PaintOperation;
.source "DrawBase6.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/VariableSupport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;
    }
.end annotation


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;


# instance fields
.field protected blacklist mName:Ljava/lang/String;

.field blacklist mV1:F

.field blacklist mV2:F

.field blacklist mV3:F

.field blacklist mV4:F

.field blacklist mV5:F

.field blacklist mV6:F

.field blacklist mValue1:F

.field blacklist mValue2:F

.field blacklist mValue3:F

.field blacklist mValue4:F

.field blacklist mValue5:F

.field blacklist mValue6:F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$1;

    const/16 v1, 0x2a

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FFFFFF)V
    .registers 8
    .param p1, "v1"    # F
    .param p2, "v2"    # F
    .param p3, "v3"    # F
    .param p4, "v4"    # F
    .param p5, "v5"    # F
    .param p6, "v6"    # F

    .line 62
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/PaintOperation;-><init>()V

    .line 42
    const-string v0, "DrawRectBase"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mName:Ljava/lang/String;

    .line 63
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue1:F

    .line 64
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue2:F

    .line 65
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue3:F

    .line 66
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue4:F

    .line 67
    iput p5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue5:F

    .line 68
    iput p6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue6:F

    .line 70
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV1:F

    .line 71
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV2:F

    .line 72
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV3:F

    .line 73
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV4:F

    .line 74
    iput p5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV5:F

    .line 75
    iput p6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV6:F

    .line 76
    return-void
.end method


# virtual methods
.method public blacklist registerListening(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 3
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 96
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue1:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 97
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue1:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 99
    :cond_11
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue2:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 100
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue2:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 102
    :cond_22
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue3:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 103
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue3:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 105
    :cond_33
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue4:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 106
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue4:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 108
    :cond_44
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue5:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 109
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue5:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 111
    :cond_55
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue6:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_66

    .line 112
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue6:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 114
    :cond_66
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV1:F

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV2:F

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV3:F

    .line 124
    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV4:F

    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    return-object v0
.end method

.method public blacklist updateVariables(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 3
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 80
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue1:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 81
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue1:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_15

    :cond_13
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue1:F

    :goto_15
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV1:F

    .line 82
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue2:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 83
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue2:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_2c

    :cond_2a
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue2:F

    :goto_2c
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV2:F

    .line 84
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue3:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 85
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue3:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_43

    :cond_41
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue3:F

    :goto_43
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV3:F

    .line 86
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue4:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 87
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue4:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_5a

    :cond_58
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue4:F

    :goto_5a
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV4:F

    .line 88
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue5:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 89
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue5:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_71

    :cond_6f
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue5:F

    :goto_71
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV5:F

    .line 90
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue6:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 91
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue6:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_88

    :cond_86
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mValue6:F

    :goto_88
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV6:F

    .line 92
    return-void
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 10
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 118
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV1:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV2:F

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV3:F

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV4:F

    iget v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV5:F

    iget v7, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;->mV6:F

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFFFF)V

    .line 119
    return-void
.end method
