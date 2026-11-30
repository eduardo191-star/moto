.class public interface abstract Lcom/android/role/RoleController;
.super Ljava/lang/Object;
.source "RoleController.java"


# virtual methods
.method public abstract getLegacyFallbackDisabledRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
.end method

.method public abstract grantDefaultRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
.end method

.method public abstract isApplicationVisibleForRole(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract isRoleVisible(Ljava/lang/String;)Z
.end method

.method public abstract onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
.end method

.method public abstract onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V
.end method

.method public abstract onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
.end method
