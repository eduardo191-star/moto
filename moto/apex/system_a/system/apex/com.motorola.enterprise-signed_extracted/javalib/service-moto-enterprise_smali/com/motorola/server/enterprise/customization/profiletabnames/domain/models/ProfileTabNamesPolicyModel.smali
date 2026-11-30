.class public Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;
.super Ljava/lang/Object;
.source "ProfileTabNamesPolicyModel.java"


# instance fields
.field private final personalProfileTabName:Ljava/lang/String;

.field private final workProfileTabName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->personalProfileTabName:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->workProfileTabName:Ljava/lang/String;

    return-void
.end method

.method public static from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;
    .registers 4

    .line 20
    new-instance v0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;

    const-string v1, "personalProfileTab"

    .line 21
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "workProfileTab"

    .line 23
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getPersonalProfileTabName()Ljava/lang/String;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->personalProfileTabName:Ljava/lang/String;

    return-object p0
.end method

.method public getWorkProfileTabName()Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->workProfileTabName:Ljava/lang/String;

    return-object p0
.end method

.method public isWorkProfileTabNameValid()Z
    .registers 2

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->workProfileTabName:Ljava/lang/String;

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x14

    if-gt p0, v0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method
