.class public final Lcom/android/server/bluetooth/airplane/ToastNotification;
.super Ljava/lang/Object;
.source "ModeListener.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;

.field public static final MAX_TOAST_COUNT:I = 0xa

.field private static final TOAST_COUNT:Ljava/lang/String; = "bluetooth_airplane_toast_count"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 0
    new-instance v0, Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/android/server/bluetooth/airplane/ToastNotification;->Companion:Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
