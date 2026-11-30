.class public abstract Lcom/android/server/wifi/util/XmlUtil$NetworkSelectionStatusXmlUtil;
.super Ljava/lang/Object;
.source "XmlUtil.java"


# direct methods
.method public static parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;
    .registers 13

    .line 1558
    new-instance v0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;-><init>()V

    const/4 v1, 0x0

    .line 1563
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasNeverDetectedCaptivePortal(Z)V

    const/4 v2, 0x1

    .line 1567
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverValidatedInternetAccess(Z)V

    const-string v3, ""

    move-object v4, v3

    .line 1570
    :goto_10
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, -0x1

    if-nez v5, :cond_d6

    .line 1571
    new-array v5, v2, [Ljava/lang/String;

    .line 1572
    invoke-static {p0, v5}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 1573
    aget-object v9, v5, v1

    if-eqz v9, :cond_cf

    .line 1576
    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_fa

    :goto_2c
    move v6, v7

    goto :goto_78

    :sswitch_2e
    const-string v6, "HasEverValidatedInternetAccess"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_37

    goto :goto_2c

    :cond_37
    const/4 v6, 0x6

    goto :goto_78

    :sswitch_39
    const-string v6, "SelectionStatus"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_42

    goto :goto_2c

    :cond_42
    const/4 v6, 0x5

    goto :goto_78

    :sswitch_44
    const-string v6, "DisableReason"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4d

    goto :goto_2c

    :cond_4d
    const/4 v6, 0x4

    goto :goto_78

    :sswitch_4f
    const-string v6, "ConnectChoice"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_58

    goto :goto_2c

    :cond_58
    const/4 v6, 0x3

    goto :goto_78

    :sswitch_5a
    const-string v10, "CaptivePortalNeverDetected"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_78

    goto :goto_2c

    :sswitch_63
    const-string v6, "ConnectChoiceRssi"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6c

    goto :goto_2c

    :cond_6c
    move v6, v2

    goto :goto_78

    :sswitch_6e
    const-string v6, "HasEverConnected"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_77

    goto :goto_2c

    :cond_77
    move v6, v1

    :cond_78
    :goto_78
    packed-switch v6, :pswitch_data_118

    .line 1599
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring unknown value name found: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v5, v1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "WifiXmlUtil"

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10

    .line 1596
    :pswitch_92
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverValidatedInternetAccess(Z)V

    goto/16 :goto_10

    .line 1578
    :pswitch_9d
    check-cast v8, Ljava/lang/String;

    move-object v3, v8

    goto/16 :goto_10

    .line 1581
    :pswitch_a2
    check-cast v8, Ljava/lang/String;

    move-object v4, v8

    goto/16 :goto_10

    .line 1584
    :pswitch_a7
    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0, v8}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoice(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1593
    :pswitch_ae
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasNeverDetectedCaptivePortal(Z)V

    goto/16 :goto_10

    .line 1587
    :pswitch_b9
    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoiceRssi(I)V

    goto/16 :goto_10

    .line 1590
    :pswitch_c4
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverConnected(Z)V

    goto/16 :goto_10

    .line 1574
    :cond_cf
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 1605
    :cond_d6
    sget-object p0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->QUALITY_NETWORK_SELECTION_STATUS:[Ljava/lang/String;

    .line 1606
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 1607
    invoke-interface {p0, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    .line 1609
    invoke-static {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonByString(Ljava/lang/String;)I

    move-result p1

    if-eq p0, v7, :cond_ed

    if-eq p1, v7, :cond_ed

    if-ne p0, v2, :cond_eb

    goto :goto_ed

    :cond_eb
    move v1, p0

    goto :goto_ee

    :cond_ed
    :goto_ed
    move p1, v1

    .line 1619
    :goto_ee
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionStatus(I)V

    .line 1620
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionDisableReason(I)V

    if-ne v1, v6, :cond_f9

    .line 1623
    invoke-virtual {v0, p1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableReasonCounter(II)V

    :cond_f9
    return-object v0

    :sswitch_data_fa
    .sparse-switch
        -0x5b26d0cf -> :sswitch_6e
        -0x49f55dfe -> :sswitch_63
        -0x384f5e54 -> :sswitch_5a
        -0x3031e4f5 -> :sswitch_4f
        -0x513fcd4 -> :sswitch_44
        0x568d8c7e -> :sswitch_39
        0x66e62fdb -> :sswitch_2e
    .end sparse-switch

    :pswitch_data_118
    .packed-switch 0x0
        :pswitch_c4
        :pswitch_b9
        :pswitch_ae
        :pswitch_a7
        :pswitch_a2
        :pswitch_9d
        :pswitch_92
    .end packed-switch
.end method

.method public static writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)V
    .registers 4

    .line 1532
    const-string v0, "SelectionStatus"

    .line 1533
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkStatusString()Ljava/lang/String;

    move-result-object v1

    .line 1532
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1534
    const-string v0, "DisableReason"

    .line 1536
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString()Ljava/lang/String;

    move-result-object v1

    .line 1534
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1537
    const-string v0, "ConnectChoice"

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1539
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoiceRssi()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1538
    const-string v1, "ConnectChoiceRssi"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1541
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1540
    const-string v1, "HasEverConnected"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1543
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasNeverDetectedCaptivePortal()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1542
    const-string v1, "CaptivePortalNeverDetected"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1545
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverValidatedInternetAccess()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 1544
    const-string v0, "HasEverValidatedInternetAccess"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
