.class public Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/OnDeviceBoot;
.super Ljava/lang/Object;
.source "OnDeviceBoot.java"


# instance fields
.field private mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/OnDeviceBoot;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 2

    if-eqz p1, :cond_7

    .line 24
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/OnDeviceBoot;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;->hideRecents()V

    :cond_7
    return-void
.end method
