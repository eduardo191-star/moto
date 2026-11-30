.class Ljava/lang/foreign/Arena$1Holder;
.super Ljava/lang/Object;
.source "Arena.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/lang/foreign/Arena;->global()Ljava/lang/foreign/Arena;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Holder"
.end annotation


# static fields
.field static final blacklist GLOBAL:Ljava/lang/foreign/Arena;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 249
    sget-object v0, Ljdk/internal/foreign/MemorySessionImpl;->GLOBAL_SESSION:Ljdk/internal/foreign/MemorySessionImpl;

    invoke-virtual {v0}, Ljdk/internal/foreign/MemorySessionImpl;->asArena()Ljdk/internal/foreign/ArenaImpl;

    move-result-object v0

    sput-object v0, Ljava/lang/foreign/Arena$1Holder;->GLOBAL:Ljava/lang/foreign/Arena;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
