.class public final Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;
.super Landroid/database/ContentObserver;
.source "RadioModeListener.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/RadioModeListenerKt;->initializeRadioModeListener(Landroid/os/Looper;Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $callback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $modeKey:Ljava/lang/String;

.field final synthetic $radio:Ljava/lang/String;

.field final synthetic $resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Landroid/content/ContentResolver;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$callback:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$resolver:Landroid/content/ContentResolver;

    iput-object p3, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$radio:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$modeKey:Ljava/lang/String;

    .line 42
    invoke-direct {p0, p5}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .line 44
    iget-object p1, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$callback:Lkotlin/jvm/functions/Function1;

    iget-object v0, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$resolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$radio:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;->$modeKey:Ljava/lang/String;

    # invokes: Lcom/android/server/bluetooth/RadioModeListenerKt;->getRadioModeValue(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    invoke-static {v0, v1, p0}, Lcom/android/server/bluetooth/RadioModeListenerKt;->access$getRadioModeValue(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
