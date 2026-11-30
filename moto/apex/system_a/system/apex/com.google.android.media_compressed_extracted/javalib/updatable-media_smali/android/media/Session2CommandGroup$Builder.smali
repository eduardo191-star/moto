.class public final Landroid/media/Session2CommandGroup$Builder;
.super Ljava/lang/Object;
.source "Session2CommandGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/Session2CommandGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private blacklist mCommands:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/media/Session2Command;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/media/Session2CommandGroup$Builder;->mCommands:Ljava/util/Set;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/media/Session2CommandGroup;)V
    .registers 2

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_c

    .line 167
    invoke-virtual {p1}, Landroid/media/Session2CommandGroup;->getCommands()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Landroid/media/Session2CommandGroup$Builder;->mCommands:Ljava/util/Set;

    return-void

    .line 165
    :cond_c
    const-string p0, "command group shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public whitelist addCommand(Landroid/media/Session2Command;)Landroid/media/Session2CommandGroup$Builder;
    .registers 3

    if-eqz p1, :cond_8

    .line 180
    iget-object v0, p0, Landroid/media/Session2CommandGroup$Builder;->mCommands:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 178
    :cond_8
    const-string p0, "command shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public whitelist build()Landroid/media/Session2CommandGroup;
    .registers 2

    .line 205
    new-instance v0, Landroid/media/Session2CommandGroup;

    iget-object p0, p0, Landroid/media/Session2CommandGroup$Builder;->mCommands:Ljava/util/Set;

    invoke-direct {v0, p0}, Landroid/media/Session2CommandGroup;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public whitelist removeCommand(Landroid/media/Session2Command;)Landroid/media/Session2CommandGroup$Builder;
    .registers 3

    if-eqz p1, :cond_8

    .line 194
    iget-object v0, p0, Landroid/media/Session2CommandGroup$Builder;->mCommands:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-object p0

    .line 192
    :cond_8
    const-string p0, "command shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
