.class public final Ldalvik/system/VirtualThreadFrame;
.super Ljava/lang/Object;
.source "VirtualThreadFrame.java"


# instance fields
.field public blacklist declaringClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public blacklist frame:[B

.field public blacklist refs:[Ljava/lang/Object;


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
