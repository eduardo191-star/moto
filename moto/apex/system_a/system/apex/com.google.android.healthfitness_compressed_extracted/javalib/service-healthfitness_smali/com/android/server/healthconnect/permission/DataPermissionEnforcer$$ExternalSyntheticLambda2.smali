.class public final synthetic Lcom/android/server/healthconnect/permission/DataPermissionEnforcer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

.field public synthetic f$1:Landroid/content/AttributionSource;


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer$$ExternalSyntheticLambda2;->f$1:Landroid/content/AttributionSource;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {v0, p1, p0}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->isPermissionGranted(Ljava/lang/String;Landroid/content/AttributionSource;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
