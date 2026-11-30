.class interface abstract Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;
.super Ljava/lang/Object;
.source "CronetUploadDataStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Natives"
.end annotation


# virtual methods
.method public abstract blacklist attachUploadDataToRequest(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;JJ)J
.end method

.method public abstract blacklist createAdapterForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)J
.end method

.method public abstract blacklist createUploadDataStreamForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;JJ)J
.end method

.method public abstract blacklist destroy(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetUploadDataStreamAdapter"
    .end annotation
.end method

.method public abstract blacklist onReadSucceeded(JIZ)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetUploadDataStreamAdapter"
    .end annotation
.end method

.method public abstract blacklist onRewindSucceeded(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetUploadDataStreamAdapter"
    .end annotation
.end method
