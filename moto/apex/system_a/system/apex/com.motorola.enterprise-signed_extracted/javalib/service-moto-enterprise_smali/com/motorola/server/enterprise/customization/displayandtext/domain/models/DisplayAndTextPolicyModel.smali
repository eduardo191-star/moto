.class public Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;
.super Ljava/lang/Object;
.source "DisplayAndTextPolicyModel.java"


# instance fields
.field private boldText:I

.field private displaySize:I

.field private fontSize:I

.field private highContrastText:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertValueToState(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method public static from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;
    .registers 3

    .line 21
    new-instance v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;-><init>()V

    .line 23
    const-string v1, "fontSize"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->fontSize:I

    .line 24
    const-string v1, "displaySize"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->displaySize:I

    .line 25
    const-string v1, "boldText"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->boldText:I

    .line 26
    const-string v1, "highContrastText"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->highContrastText:I

    return-object v0
.end method


# virtual methods
.method public getBoldText()I
    .registers 1

    .line 40
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->boldText:I

    return p0
.end method

.method public getDisplaySize()I
    .registers 1

    .line 36
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->displaySize:I

    return p0
.end method

.method public getFontSize()I
    .registers 1

    .line 32
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->fontSize:I

    return p0
.end method

.method public getHighContrastText()I
    .registers 1

    .line 44
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->highContrastText:I

    return p0
.end method

.method public isBoldTextValid()Z
    .registers 3

    .line 56
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->boldText:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v1, 0x2

    if-ne p0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :cond_a
    :goto_a
    return v0
.end method

.method public isDisplaySizeValid()Z
    .registers 3

    .line 52
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->displaySize:I

    const/4 v0, 0x1

    if-gt v0, p0, :cond_9

    const/4 v1, 0x5

    if-gt p0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public isFontSizeValid()Z
    .registers 3

    .line 48
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->fontSize:I

    const/4 v0, 0x1

    if-gt v0, p0, :cond_9

    const/4 v1, 0x7

    if-gt p0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public isHighContrastTextValid()Z
    .registers 3

    .line 61
    iget p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->highContrastText:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v1, 0x2

    if-ne p0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :cond_a
    :goto_a
    return v0
.end method
