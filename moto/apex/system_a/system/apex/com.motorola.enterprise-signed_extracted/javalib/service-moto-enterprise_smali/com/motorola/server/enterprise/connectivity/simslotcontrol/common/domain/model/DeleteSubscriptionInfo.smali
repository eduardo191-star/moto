.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;
.super Ljava/lang/Object;
.source "DeleteSubscriptionInfo.java"


# instance fields
.field private final mPendingIntent:Landroid/app/PendingIntent;

.field private final mSubscriptionId:I


# direct methods
.method public constructor <init>(ILandroid/app/PendingIntent;)V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;->mSubscriptionId:I

    .line 19
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;->mPendingIntent:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public getPendingIntent()Landroid/app/PendingIntent;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;->mPendingIntent:Landroid/app/PendingIntent;

    return-object p0
.end method

.method public getSubscriptionId()I
    .registers 1

    .line 23
    iget p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;->mSubscriptionId:I

    return p0
.end method
