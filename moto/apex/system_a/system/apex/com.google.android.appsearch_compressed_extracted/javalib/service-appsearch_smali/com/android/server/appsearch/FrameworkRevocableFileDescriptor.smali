.class public final Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final sLock:Ljava/lang/Object;

.field public static volatile sRevocableFdHandler:Landroid/os/Handler;


# instance fields
.field public mCallback:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;

.field public mInner:Ljava/io/FileDescriptor;

.field public mOnCloseListener:Landroid/os/ParcelFileDescriptor$OnCloseListener;

.field public mOuter:Landroid/os/ParcelFileDescriptor;

.field public volatile mRevoked:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->sLock:Ljava/lang/Object;

    .line 7
    .line 8
    return-void
.end method
