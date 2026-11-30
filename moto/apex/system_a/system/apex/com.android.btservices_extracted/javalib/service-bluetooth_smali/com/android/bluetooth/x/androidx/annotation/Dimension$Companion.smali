.class public final Lcom/android/bluetooth/x/androidx/annotation/Dimension$Companion;
.super Ljava/lang/Object;
.source "Dimension.jvm.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/x/androidx/annotation/Dimension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/android/bluetooth/x/androidx/annotation/Dimension$Companion;

.field public static final DP:I = 0x0

.field public static final PX:I = 0x1

.field public static final SP:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 0
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/Dimension$Companion;

    invoke-direct {v0}, Lcom/android/bluetooth/x/androidx/annotation/Dimension$Companion;-><init>()V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/Dimension$Companion;->$$INSTANCE:Lcom/android/bluetooth/x/androidx/annotation/Dimension$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
