.class Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;
.super Ljava/lang/ClassLoader;
.source "JNIUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/JNIUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JniClassLoader"
.end annotation


# instance fields
.field blacklist mDelegate:Ljava/lang/ClassLoader;


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 63
    const-class v0, Landroid/net/http/internal/org/chromium/base/JNIUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ClassLoader;-><init>(Ljava/lang/ClassLoader;)V

    .line 64
    return-void
.end method


# virtual methods
.method public whitelist test-api findClass(Ljava/lang/String;)Ljava/lang/Class;
    .registers 4
    .param p1, "cn"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;->mDelegate:Ljava/lang/ClassLoader;

    .line 70
    .local v0, "delegate":Ljava/lang/ClassLoader;
    if-eqz v0, :cond_9

    .line 71
    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    return-object v1

    .line 73
    :cond_9
    invoke-super {p0, p1}, Ljava/lang/ClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    return-object v1
.end method
