.class public Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;
.super Ljava/lang/Object;
.source "MboOceController.java"


# instance fields
.field public mReasonCode:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 209
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;->halToFrameworkMboAssocRDisallowedReasonCode(I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;->mReasonCode:I

    return-void
.end method

.method private halToFrameworkMboAssocRDisallowedReasonCode(I)I
    .registers 2

    .line 0
    if-eqz p1, :cond_14

    const/4 p0, 0x1

    if-eq p1, p0, :cond_13

    const/4 p0, 0x2

    if-eq p1, p0, :cond_13

    const/4 p0, 0x3

    if-eq p1, p0, :cond_13

    const/4 p0, 0x4

    if-eq p1, p0, :cond_13

    const/4 p0, 0x5

    if-eq p1, p0, :cond_13

    const/16 p0, 0xfe

    :cond_13
    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MboAssocDisallowedAttr Reason code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;->mReasonCode:I

    .line 215
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
