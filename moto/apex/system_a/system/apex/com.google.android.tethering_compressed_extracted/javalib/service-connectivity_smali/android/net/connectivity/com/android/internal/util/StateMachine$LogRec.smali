.class public Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/internal/util/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LogRec"
.end annotation


# instance fields
.field private mDstState:Landroid/net/connectivity/com/android/internal/util/IState;

.field private mInfo:Ljava/lang/String;

.field private mOrgState:Landroid/net/connectivity/com/android/internal/util/IState;

.field private mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

.field private mState:Landroid/net/connectivity/com/android/internal/util/IState;

.field private mTime:J

.field private mWhat:I


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V
    .registers 7

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 473
    invoke-virtual/range {p0 .. p6}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->update(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 9

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "time="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 539
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 540
    iget-wide v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mTime:J

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 541
    const-string v1, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    move-object v7, v2

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 542
    const-string v1, " processed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mState:Landroid/net/connectivity/com/android/internal/util/IState;

    const-string v2, "<null>"

    if-nez v1, :cond_2f

    move-object v1, v2

    goto :goto_33

    :cond_2f
    invoke-interface {v1}, Landroid/net/connectivity/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    const-string v1, " org="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 545
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mOrgState:Landroid/net/connectivity/com/android/internal/util/IState;

    if-nez v1, :cond_41

    move-object v1, v2

    goto :goto_45

    :cond_41
    invoke-interface {v1}, Landroid/net/connectivity/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    const-string v1, " dest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mDstState:Landroid/net/connectivity/com/android/internal/util/IState;

    if-nez v1, :cond_52

    goto :goto_56

    :cond_52
    invoke-interface {v1}, Landroid/net/connectivity/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_56
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    const-string v1, " what="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    if-eqz v1, :cond_69

    iget v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mWhat:I

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_6b

    :cond_69
    const-string v1, ""

    .line 550
    :goto_6b
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8a

    .line 551
    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mWhat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 552
    const-string v1, "(0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mWhat:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 554
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8d

    .line 556
    :cond_8a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    :goto_8d
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mInfo:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9f

    .line 559
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 560
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mInfo:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 562
    :cond_9f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V
    .registers 9

    .line 484
    iput-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    .line 485
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mTime:J

    if-eqz p2, :cond_d

    .line 486
    iget p1, p2, Landroid/os/Message;->what:I

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    iput p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mWhat:I

    .line 487
    iput-object p3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mInfo:Ljava/lang/String;

    .line 488
    iput-object p4, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mState:Landroid/net/connectivity/com/android/internal/util/IState;

    .line 489
    iput-object p5, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mOrgState:Landroid/net/connectivity/com/android/internal/util/IState;

    .line 490
    iput-object p6, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->mDstState:Landroid/net/connectivity/com/android/internal/util/IState;

    return-void
.end method
