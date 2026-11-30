.class public Lcom/motorola/server/enterprise/connectivity/SimData;
.super Ljava/lang/Object;
.source "SimData.java"


# instance fields
.field private iccId:Ljava/lang/String;

.field private pinNew:Ljava/lang/String;

.field private pinOriginal:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/SimData;->iccId:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/SimData;->pinOriginal:Ljava/lang/String;

    .line 15
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/SimData;->pinNew:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getIccId()Ljava/lang/String;
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimData;->iccId:Ljava/lang/String;

    return-object p0
.end method

.method public getPinNew()Ljava/lang/String;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimData;->pinNew:Ljava/lang/String;

    return-object p0
.end method

.method public getPinOriginal()Ljava/lang/String;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/SimData;->pinOriginal:Ljava/lang/String;

    return-object p0
.end method
