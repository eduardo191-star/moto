.class public Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/ResetDisallowRecentApps;
.super Ljava/lang/Object;
.source "ResetDisallowRecentApps.java"


# instance fields
.field private mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/ResetDisallowRecentApps;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/ResetDisallowRecentApps;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;->showRecents()V

    return-void
.end method
