.class public final Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting$Companion;
.super Ljava/lang/Object;
.source "VisibleForTesting.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting$Companion;

.field public static final NONE:I = 0x5

.field public static final PACKAGE_PRIVATE:I = 0x3

.field public static final PRIVATE:I = 0x2

.field public static final PROTECTED:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 0
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting$Companion;

    invoke-direct {v0}, Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting$Companion;-><init>()V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting$Companion;->$$INSTANCE:Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
