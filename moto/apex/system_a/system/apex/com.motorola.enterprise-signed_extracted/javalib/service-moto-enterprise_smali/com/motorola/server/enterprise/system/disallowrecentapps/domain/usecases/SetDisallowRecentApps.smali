.class public Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;
.super Ljava/lang/Object;
.source "SetDisallowRecentApps.java"


# instance fields
.field private mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 2

    if-eqz p1, :cond_8

    .line 23
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;->hideRecents()V

    goto :goto_d

    .line 25
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;->showRecents()V

    :goto_d
    return-void
.end method
