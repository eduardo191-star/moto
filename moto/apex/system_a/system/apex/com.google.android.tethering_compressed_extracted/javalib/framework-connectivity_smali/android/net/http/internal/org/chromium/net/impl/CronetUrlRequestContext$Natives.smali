.class interface abstract Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;
.super Ljava/lang/Object;
.source "CronetUrlRequestContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Natives"
.end annotation


# virtual methods
.method public abstract blacklist addPkp(JLjava/lang/String;[[BZJ)V
.end method

.method public abstract blacklist addQuicHint(JLjava/lang/String;II)V
.end method

.method public abstract blacklist configureNetworkQualityEstimatorForTesting(JZZZ)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist createRequestContextAdapter(J)J
.end method

.method public abstract blacklist createRequestContextConfig([B)J
.end method

.method public abstract blacklist destroy(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist flushWritePropertiesForTesting(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist initRequestContextOnInitThread(JLandroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist provideRTTObservations(JZ)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist provideThroughputObservations(JZ)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist startNetLogToDisk(JLjava/lang/String;ZI)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist startNetLogToFile(JLjava/lang/String;Z)Z
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method

.method public abstract blacklist stopNetLog(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetContextAdapter"
    .end annotation
.end method
