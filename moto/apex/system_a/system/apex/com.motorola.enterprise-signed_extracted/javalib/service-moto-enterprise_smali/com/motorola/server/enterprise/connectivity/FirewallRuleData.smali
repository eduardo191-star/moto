.class public Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;
.super Ljava/lang/Object;
.source "FirewallRuleData.java"


# instance fields
.field private filterType:I

.field private urlList:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFilterType()I
    .registers 1

    .line 20
    iget p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->filterType:I

    return p0
.end method

.method public getUrlList()Ljava/lang/String;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->urlList:Ljava/lang/String;

    return-object p0
.end method

.method public setFilterType(I)V
    .registers 2

    .line 12
    iput p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->filterType:I

    return-void
.end method

.method public setUrlList(Ljava/lang/String;)V
    .registers 2

    .line 16
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->urlList:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "filterType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getFilterType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", urlList: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getUrlList()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
