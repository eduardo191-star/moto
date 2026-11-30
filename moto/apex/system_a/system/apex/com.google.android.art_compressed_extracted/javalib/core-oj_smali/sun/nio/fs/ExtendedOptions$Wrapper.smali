.class final Lsun/nio/fs/ExtendedOptions$Wrapper;
.super Ljava/lang/Object;
.source "ExtendedOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/ExtendedOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Wrapper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final blacklist option:Ljava/lang/Object;

.field private final blacklist param:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetoption(Lsun/nio/fs/ExtendedOptions$Wrapper;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lsun/nio/fs/ExtendedOptions$Wrapper;->option:Ljava/lang/Object;

    return-object p0
.end method

.method constructor blacklist <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .param p1, "option"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TT;)V"
        }
    .end annotation

    .line 52
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$Wrapper;, "Lsun/nio/fs/ExtendedOptions$Wrapper<TT;>;"
    .local p2, "param":Ljava/lang/Object;, "TT;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lsun/nio/fs/ExtendedOptions$Wrapper;->option:Ljava/lang/Object;

    .line 54
    iput-object p2, p0, Lsun/nio/fs/ExtendedOptions$Wrapper;->param:Ljava/lang/Object;

    .line 55
    return-void
.end method


# virtual methods
.method blacklist parameter()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 58
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$Wrapper;, "Lsun/nio/fs/ExtendedOptions$Wrapper<TT;>;"
    iget-object v0, p0, Lsun/nio/fs/ExtendedOptions$Wrapper;->param:Ljava/lang/Object;

    return-object v0
.end method
