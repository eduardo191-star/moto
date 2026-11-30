.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;
.super Ljava/lang/Object;
.source "SetBookmarkShortcutUseCase.java"


# instance fields
.field private final mSetBookmarkShorcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;)V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;->mSetBookmarkShorcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;

    return-void
.end method


# virtual methods
.method public setBookmarkShortcuts([Landroid/os/Bundle;)V
    .registers 3

    .line 21
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;->mSetBookmarkShorcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;->execute([Landroid/os/Bundle;Z)Z

    return-void
.end method
