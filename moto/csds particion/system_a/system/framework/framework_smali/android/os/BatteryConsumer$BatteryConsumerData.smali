.class Landroid/os/BatteryConsumer$BatteryConsumerData;
.super Ljava/lang/Object;
.source "BatteryConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/BatteryConsumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BatteryConsumerData"
.end annotation


# instance fields
.field public final blacklist layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

.field private final blacklist mCursorRow:I

.field private final blacklist mCursorWindow:Landroid/database/CursorWindow;


# direct methods
.method constructor blacklist <init>(Landroid/database/CursorWindow;ILandroid/os/BatteryConsumer$BatteryConsumerDataLayout;)V
    .registers 4
    .param p1, "cursorWindow"    # Landroid/database/CursorWindow;
    .param p2, "cursorRow"    # I
    .param p3, "layout"    # Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    .line 577
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 578
    iput-object p1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    .line 579
    iput p2, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    .line 580
    iput-object p3, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    .line 581
    return-void
.end method

.method static blacklist create(Landroid/database/CursorWindow;Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;)Landroid/os/BatteryConsumer$BatteryConsumerData;
    .registers 5
    .param p0, "cursorWindow"    # Landroid/database/CursorWindow;
    .param p1, "layout"    # Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    .line 586
    invoke-virtual {p0}, Landroid/database/CursorWindow;->getNumRows()I

    move-result v0

    .line 587
    .local v0, "cursorRow":I
    invoke-virtual {p0}, Landroid/database/CursorWindow;->allocRow()Z

    move-result v1

    if-nez v1, :cond_23

    .line 588
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot allocate BatteryConsumerData: too many UIDs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BatteryConsumer"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    const/4 v0, -0x1

    .line 591
    :cond_23
    new-instance v1, Landroid/os/BatteryConsumer$BatteryConsumerData;

    invoke-direct {v1, p0, v0, p1}, Landroid/os/BatteryConsumer$BatteryConsumerData;-><init>(Landroid/database/CursorWindow;ILandroid/os/BatteryConsumer$BatteryConsumerDataLayout;)V

    return-object v1
.end method


# virtual methods
.method blacklist getDouble(I)D
    .registers 4
    .param p1, "columnIndex"    # I

    .line 654
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    .line 655
    const-wide/16 v0, 0x0

    return-wide v0

    .line 657
    :cond_8
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, v1, p1}, Landroid/database/CursorWindow;->getDouble(II)D

    move-result-wide v0

    return-wide v0
.end method

.method blacklist getInt(I)I
    .registers 4
    .param p1, "columnIndex"    # I

    .line 640
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 641
    const/4 v0, 0x0

    return v0

    .line 643
    :cond_7
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, v1, p1}, Landroid/database/CursorWindow;->getInt(II)I

    move-result v0

    return v0
.end method

.method blacklist getKey(II)Landroid/os/BatteryConsumer$Key;
    .registers 9
    .param p1, "componentId"    # I
    .param p2, "processState"    # I

    .line 614
    const/16 v0, 0x12

    const/4 v1, 0x0

    if-lt p1, v0, :cond_6

    .line 615
    return-object v1

    .line 618
    :cond_6
    const/4 v0, 0x0

    if-nez p2, :cond_12

    .line 621
    iget-object v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-object v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    aget-object v1, v1, p1

    aget-object v0, v1, v0

    return-object v0

    .line 623
    :cond_12
    iget-object v2, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    aget-object v2, v2, p1

    array-length v3, v2

    :goto_19
    if-ge v0, v3, :cond_25

    aget-object v4, v2, v0

    .line 624
    .local v4, "key":Landroid/os/BatteryConsumer$Key;
    iget v5, v4, Landroid/os/BatteryConsumer$Key;->processState:I

    if-ne v5, p2, :cond_22

    .line 625
    return-object v4

    .line 623
    .end local v4    # "key":Landroid/os/BatteryConsumer$Key;
    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 629
    :cond_25
    return-object v1
.end method

.method blacklist getKeyOrThrow(II)Landroid/os/BatteryConsumer$Key;
    .registers 7
    .param p1, "componentId"    # I
    .param p2, "processState"    # I

    .line 599
    invoke-virtual {p0, p1, p2}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getKey(II)Landroid/os/BatteryConsumer$Key;

    move-result-object v0

    .line 600
    .local v0, "key":Landroid/os/BatteryConsumer$Key;
    if-nez v0, :cond_42

    .line 601
    const-string v1, "Unsupported power component ID: "

    if-nez p2, :cond_21

    .line 602
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 605
    :cond_21
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " process state: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 610
    :cond_42
    return-object v0
.end method

.method public blacklist getKeys(I)[Landroid/os/BatteryConsumer$Key;
    .registers 3
    .param p1, "componentId"    # I

    .line 595
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-object v0, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    aget-object v0, v0, p1

    return-object v0
.end method

.method blacklist getLong(I)J
    .registers 4
    .param p1, "columnIndex"    # I

    .line 668
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    .line 669
    const-wide/16 v0, 0x0

    return-wide v0

    .line 671
    :cond_8
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, v1, p1}, Landroid/database/CursorWindow;->getLong(II)J

    move-result-wide v0

    return-wide v0
.end method

.method blacklist getString(I)Ljava/lang/String;
    .registers 4
    .param p1, "columnIndex"    # I

    .line 682
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 683
    const/4 v0, 0x0

    return-object v0

    .line 685
    :cond_7
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, v1, p1}, Landroid/database/CursorWindow;->getString(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method blacklist putDouble(ID)V
    .registers 6
    .param p1, "columnIndex"    # I
    .param p2, "value"    # D

    .line 647
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 648
    return-void

    .line 650
    :cond_6
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, p2, p3, v1, p1}, Landroid/database/CursorWindow;->putDouble(DII)Z

    .line 651
    return-void
.end method

.method blacklist putInt(II)V
    .registers 7
    .param p1, "columnIndex"    # I
    .param p2, "value"    # I

    .line 633
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 634
    return-void

    .line 636
    :cond_6
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    int-to-long v1, p2

    iget v3, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/database/CursorWindow;->putLong(JII)Z

    .line 637
    return-void
.end method

.method blacklist putLong(IJ)V
    .registers 6
    .param p1, "columnIndex"    # I
    .param p2, "value"    # J

    .line 661
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 662
    return-void

    .line 664
    :cond_6
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, p2, p3, v1, p1}, Landroid/database/CursorWindow;->putLong(JII)Z

    .line 665
    return-void
.end method

.method blacklist putString(ILjava/lang/String;)V
    .registers 5
    .param p1, "columnIndex"    # I
    .param p2, "value"    # Ljava/lang/String;

    .line 675
    iget v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 676
    return-void

    .line 678
    :cond_6
    iget-object v0, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorWindow:Landroid/database/CursorWindow;

    iget v1, p0, Landroid/os/BatteryConsumer$BatteryConsumerData;->mCursorRow:I

    invoke-virtual {v0, p2, v1, p1}, Landroid/database/CursorWindow;->putString(Ljava/lang/String;II)Z

    .line 679
    return-void
.end method
