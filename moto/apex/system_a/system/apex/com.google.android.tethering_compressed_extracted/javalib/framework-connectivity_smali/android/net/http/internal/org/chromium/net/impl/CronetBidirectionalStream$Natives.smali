.class interface abstract Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;
.super Ljava/lang/Object;
.source "CronetBidirectionalStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Natives"
.end annotation


# virtual methods
.method public abstract blacklist createBidirectionalStream(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;JZZIZIJ)J
.end method

.method public abstract blacklist destroy(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetBidirectionalStreamAdapter"
    .end annotation
.end method

.method public abstract blacklist readData(JLjava/nio/ByteBuffer;II)Z
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetBidirectionalStreamAdapter"
    .end annotation
.end method

.method public abstract blacklist sendRequestHeaders(J)V
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetBidirectionalStreamAdapter"
    .end annotation
.end method

.method public abstract blacklist start(JLjava/lang/String;ILjava/lang/String;[Ljava/lang/String;Z)I
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetBidirectionalStreamAdapter"
    .end annotation
.end method

.method public abstract blacklist writevData(J[Ljava/nio/ByteBuffer;[I[IZ)Z
    .annotation runtime Landroid/net/http/internal/org/jni_zero/NativeClassQualifiedName;
        value = "CronetBidirectionalStreamAdapter"
    .end annotation
.end method
