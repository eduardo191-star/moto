.class public abstract Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"

# interfaces
.implements Lcom/android/server/art/model/DetailedDexInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SecondaryDexInfo"
.end annotation


# static fields
.field public static final UNSUPPORTED_CLASS_LOADER_CONTEXT:Ljava/lang/String; = "=UnsupportedClassLoaderContext="

.field public static final VARYING_CLASS_LOADER_CONTEXTS:Ljava/lang/String; = "=VaryingClassLoaderContexts="


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1031
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract abiNames()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public classLoaderContext()Ljava/lang/String;
    .registers 3

    .line 1065
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->displayClassLoaderContext()Ljava/lang/String;

    move-result-object v0

    const-string v1, "=UnsupportedClassLoaderContext="

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 1066
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->displayClassLoaderContext()Ljava/lang/String;

    move-result-object v0

    const-string v1, "=VaryingClassLoaderContexts="

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 1067
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->displayClassLoaderContext()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract dexPath()Ljava/lang/String;
.end method

.method public abstract displayClassLoaderContext()Ljava/lang/String;
.end method

.method public abstract isUsedByOtherApps()Z
.end method

.method public abstract loaders()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/android/server/art/DexUseManagerLocal$DexLoader;",
            ">;"
        }
    .end annotation
.end method

.method public abstract userHandle()Landroid/os/UserHandle;
.end method
