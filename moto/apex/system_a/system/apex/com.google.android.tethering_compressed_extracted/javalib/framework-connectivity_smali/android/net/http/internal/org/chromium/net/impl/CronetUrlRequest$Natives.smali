.class interface abstract Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;
.super Ljava/lang/Object;
.source "CronetUrlRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Natives"
.end annotation


# virtual methods
.method public abstract blacklist addRequestHeader(JLjava/lang/String;Ljava/lang/String;)Z
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method

.method public abstract blacklist createRequestAdapter(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;JLjava/lang/String;IZZZIZII[BLjava/nio/ByteBuffer;IILjava/lang/String;J)J
.end method

.method public abstract blacklist destroy(JZ)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method

.method public abstract blacklist followDeferredRedirect(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method

.method public abstract blacklist getStatus(JLandroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method

.method public abstract blacklist readData(JLjava/nio/ByteBuffer;II)Z
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method

.method public abstract blacklist setHttpMethod(JLjava/lang/String;)Z
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method

.method public abstract blacklist start(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetURLRequestAdapter"
    .end annotation
.end method
