.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;
.super Lcom/android/internal/widget/remotecompose/core/PaintOperation;
.source "DrawBitmap.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/VariableSupport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;
    }
.end annotation


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;


# instance fields
.field blacklist mBottom:F

.field blacklist mDescriptionId:I

.field blacklist mId:I

.field blacklist mLeft:F

.field blacklist mOutputBottom:F

.field blacklist mOutputLeft:F

.field blacklist mOutputRight:F

.field blacklist mOutputTop:F

.field blacklist mRight:F

.field blacklist mTop:F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 30
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion-IA;)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;

    return-void
.end method

.method public constructor blacklist <init>(IFFFFI)V
    .registers 8
    .param p1, "imageId"    # I
    .param p2, "left"    # F
    .param p3, "top"    # F
    .param p4, "right"    # F
    .param p5, "bottom"    # F
    .param p6, "descriptionId"    # I

    .line 48
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/PaintOperation;-><init>()V

    .line 40
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mDescriptionId:I

    .line 49
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    .line 50
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    .line 51
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    .line 52
    iput p5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    .line 53
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mId:I

    .line 54
    iput p6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mDescriptionId:I

    .line 55
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 8
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 142
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mId:I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputLeft:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputTop:F

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputRight:F

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputBottom:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->drawBitmap(IFFFF)V

    .line 146
    return-void
.end method

.method public blacklist registerListening(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 3
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 71
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 72
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 74
    :cond_11
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 75
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 77
    :cond_22
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 78
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 80
    :cond_33
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 81
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 83
    :cond_44
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DrawBitmap (desc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mDescriptionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist updateVariables(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 3
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 59
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 60
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_15

    :cond_13
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    :goto_15
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputLeft:F

    .line 61
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 62
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_2c

    :cond_2a
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    :goto_2c
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputTop:F

    .line 63
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 64
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_43

    :cond_41
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    :goto_43
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputRight:F

    .line 65
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 66
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v0

    goto :goto_5a

    :cond_58
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    :goto_5a
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mOutputBottom:F

    .line 67
    return-void
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 10
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 87
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mId:I

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mLeft:F

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mTop:F

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mRight:F

    iget v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mBottom:F

    iget v7, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap;->mDescriptionId:I

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBitmap$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IFFFFI)V

    .line 88
    return-void
.end method
