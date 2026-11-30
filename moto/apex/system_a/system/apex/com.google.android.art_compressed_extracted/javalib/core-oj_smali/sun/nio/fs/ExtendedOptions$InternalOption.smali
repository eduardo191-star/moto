.class public final Lsun/nio/fs/ExtendedOptions$InternalOption;
.super Ljava/lang/Object;
.source "ExtendedOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/ExtendedOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InternalOption"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 68
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist registerInternal(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5
    .param p1, "option"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TT;)V"
        }
    .end annotation

    .line 71
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    .local p2, "param":Ljava/lang/Object;, "TT;"
    new-instance v0, Lsun/nio/fs/ExtendedOptions$Wrapper;

    invoke-direct {v0, p1, p2}, Lsun/nio/fs/ExtendedOptions$Wrapper;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 72
    .local v0, "wrapper":Lsun/nio/fs/ExtendedOptions$Wrapper;, "Lsun/nio/fs/ExtendedOptions$Wrapper<TT;>;"
    invoke-static {}, Lsun/nio/fs/ExtendedOptions;->-$$Nest$sfgetinternalToExternal()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    return-void
.end method


# virtual methods
.method public blacklist matches(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "option"    # Ljava/lang/Object;

    .line 109
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    invoke-static {}, Lsun/nio/fs/ExtendedOptions;->-$$Nest$sfgetinternalToExternal()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/nio/fs/ExtendedOptions$Wrapper;

    .line 110
    .local v0, "wrapper":Lsun/nio/fs/ExtendedOptions$Wrapper;, "Lsun/nio/fs/ExtendedOptions$Wrapper<*>;"
    const/4 v1, 0x0

    if-nez v0, :cond_e

    .line 111
    return v1

    .line 113
    :cond_e
    invoke-static {v0}, Lsun/nio/fs/ExtendedOptions$Wrapper;->-$$Nest$fgetoption(Lsun/nio/fs/ExtendedOptions$Wrapper;)Ljava/lang/Object;

    move-result-object v2

    if-ne p1, v2, :cond_15

    const/4 v1, 0x1

    :cond_15
    return v1
.end method

.method public blacklist parameter()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 121
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    invoke-static {}, Lsun/nio/fs/ExtendedOptions;->-$$Nest$sfgetinternalToExternal()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/nio/fs/ExtendedOptions$Wrapper;

    .line 122
    .local v0, "wrapper":Lsun/nio/fs/ExtendedOptions$Wrapper;, "Lsun/nio/fs/ExtendedOptions$Wrapper<*>;"
    if-nez v0, :cond_e

    .line 123
    const/4 v1, 0x0

    return-object v1

    .line 125
    :cond_e
    invoke-virtual {v0}, Lsun/nio/fs/ExtendedOptions$Wrapper;->parameter()Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public blacklist register(Ljava/nio/file/CopyOption;)V
    .registers 3
    .param p1, "option"    # Ljava/nio/file/CopyOption;

    .line 86
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;->registerInternal(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 87
    return-void
.end method

.method public blacklist register(Ljava/nio/file/OpenOption;)V
    .registers 3
    .param p1, "option"    # Ljava/nio/file/OpenOption;

    .line 79
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;->registerInternal(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 80
    return-void
.end method

.method public blacklist register(Ljava/nio/file/WatchEvent$Modifier;)V
    .registers 3
    .param p1, "option"    # Ljava/nio/file/WatchEvent$Modifier;

    .line 93
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lsun/nio/fs/ExtendedOptions$InternalOption;->registerInternal(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 94
    return-void
.end method

.method public blacklist register(Ljava/nio/file/WatchEvent$Modifier;Ljava/lang/Object;)V
    .registers 3
    .param p1, "option"    # Ljava/nio/file/WatchEvent$Modifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/WatchEvent$Modifier;",
            "TT;)V"
        }
    .end annotation

    .line 101
    .local p0, "this":Lsun/nio/fs/ExtendedOptions$InternalOption;, "Lsun/nio/fs/ExtendedOptions$InternalOption<TT;>;"
    .local p2, "param":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p1, p2}, Lsun/nio/fs/ExtendedOptions$InternalOption;->registerInternal(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 102
    return-void
.end method
