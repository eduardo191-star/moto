.class public Lcom/android/server/wifi/util/FrameParser;
.super Ljava/lang/Object;
.source "FrameParser.java"


# static fields
.field private static final HTTP_PORTS:Ljava/util/Set;


# instance fields
.field public mMostSpecificProtocolString:Ljava/lang/String;

.field public mResultString:Ljava/lang/String;

.field public mTypeString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 163
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/wifi/util/FrameParser;->HTTP_PORTS:Ljava/util/Set;

    const/16 v1, 0x50

    .line 165
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xc38

    .line 166
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xc3c

    .line 167
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x1761

    .line 168
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x1f90

    .line 169
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x1f98

    .line 170
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x2c6b

    .line 171
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x76c

    .line 172
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xb35

    .line 173
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xa96

    .line 174
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(B[B)V
    .registers 4

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const-string v0, "N/A"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mResultString:Ljava/lang/String;

    .line 54
    :try_start_b
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 55
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1b

    .line 57
    invoke-direct {p0, p2}, Lcom/android/server/wifi/util/FrameParser;->parseEthernetFrame(Ljava/nio/ByteBuffer;)V

    return-void

    :cond_1b
    const/4 v0, 0x2

    if-ne p1, v0, :cond_21

    .line 59
    invoke-direct {p0, p2}, Lcom/android/server/wifi/util/FrameParser;->parseManagementFrame(Ljava/nio/ByteBuffer;)V
    :try_end_21
    .catch Ljava/nio/BufferUnderflowException; {:try_start_b .. :try_end_21} :catch_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_21} :catch_22

    :cond_21
    return-void

    :catch_22
    move-exception p0

    .line 62
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Dissection aborted mid-frame: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FrameParser"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static decodeDhcpMessageType(S)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_2a

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 282
    :pswitch_12
    const-string p0, "Inform"

    return-object p0

    .line 280
    :pswitch_15
    const-string p0, "Release"

    return-object p0

    .line 278
    :pswitch_18
    const-string p0, "Nak"

    return-object p0

    .line 276
    :pswitch_1b
    const-string p0, "Ack"

    return-object p0

    .line 274
    :pswitch_1e
    const-string p0, "Decline"

    return-object p0

    .line 272
    :pswitch_21
    const-string p0, "Request"

    return-object p0

    .line 270
    :pswitch_24
    const-string p0, "Offer"

    return-object p0

    .line 268
    :pswitch_27
    const-string p0, "Discover"

    return-object p0

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
    .end packed-switch
.end method

.method private decodeIeee80211ReasonCode(S)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_c0

    .line 814
    const-string p0, "Reserved"

    return-object p0

    .line 812
    :pswitch_6
    const-string p0, "The mesh STA performs channel switching with unspecified reason."

    return-object p0

    .line 810
    :pswitch_9
    const-string p0, "The mesh STA performs channel switch to meet regulatory requirements."

    return-object p0

    .line 807
    :pswitch_c
    const-string p0, "The Deauthentication frame was sent because the MAC address of the STA already exists in the mesh BSS. See 11.3.6."

    return-object p0

    .line 804
    :pswitch_f
    const-string p0, "The mesh STA determines that the link to the next hop of an active path in its forwarding information is no longer usable."

    return-object p0

    .line 802
    :pswitch_12
    const-string p0, "The mesh STA does not have forwarding information for this destination."

    return-object p0

    .line 799
    :pswitch_15
    const-string p0, "The mesh STA does not have proxy information for this external destination."

    return-object p0

    .line 795
    :pswitch_18
    const-string p0, "The mesh STA fails the authenticated mesh peering exchange because due to failure in selecting either the pairwise ciphersuite or group ciphersuite"

    return-object p0

    .line 792
    :pswitch_1b
    const-string p0, "The mesh STA receives inconsistent information about the mesh parameters between mesh peering Management frames"

    return-object p0

    .line 789
    :pswitch_1e
    const-string p0, "The mesh STA fails to unwrap the GTK or the values in the wrapped contents do not match"

    return-object p0

    .line 787
    :pswitch_21
    const-string p0, "The confirmTimer for the mesh peering instance times out."

    return-object p0

    .line 784
    :pswitch_24
    const-string p0, "The mesh STA has resent dot11MeshMaxRetries Mesh Peering Open frames, without receiving a Mesh Peering Confirm frame."

    return-object p0

    .line 781
    :pswitch_27
    const-string p0, "The mesh STA has received a Mesh Peering Close frame requesting to close the mesh peering."

    return-object p0

    .line 778
    :pswitch_2a
    const-string p0, "The received information violates the Mesh Configuration policy configured in the mesh STA profile"

    return-object p0

    .line 776
    :pswitch_2d
    const-string p0, "The mesh STA has reached the supported maximum number of peer mesh STAs"

    return-object p0

    .line 774
    :pswitch_30
    const-string p0, "Mesh peering canceled for unknown reasons"

    return-object p0

    .line 772
    :pswitch_33
    const-string p0, "Invalid FTE"

    return-object p0

    .line 770
    :pswitch_36
    const-string p0, "Invalid MDE"

    return-object p0

    .line 768
    :pswitch_39
    const-string p0, "Invalid pairwise master key identifier (PMKID)"

    return-object p0

    .line 766
    :pswitch_3c
    const-string p0, "Invalid FT Action frame count"

    return-object p0

    .line 762
    :pswitch_3f
    const-string p0, "In a DLS Teardown frame: The teardown was initiated by the AP. In a Disassociation frame: Disassociated due to external service requirements"

    return-object p0

    .line 758
    :pswitch_42
    const-string p0, "In a DLS Teardown frame: The teardown was initiated by the DLS peer. In a Disassociation frame: Disassociated because authorized access limit reached"

    return-object p0

    .line 756
    :pswitch_45
    const-string p0, "Peer STA does not support the requested cipher suite"

    return-object p0

    .line 754
    :pswitch_48
    const-string p0, "<unspecified>"

    return-object p0

    .line 748
    :pswitch_4b
    const-string p0, "Requested from peer STA due to timeout"

    return-object p0

    .line 745
    :pswitch_4e
    const-string p0, "Requesting STA received frames using a mechanism for which a setup has not been completed"

    return-object p0

    .line 743
    :pswitch_51
    const-string p0, "Requesting STA is no longer using the stream or session"

    return-object p0

    .line 741
    :pswitch_54
    const-string p0, "Requesting STA is leaving the BSS (or resetting)"

    return-object p0

    .line 739
    :pswitch_57
    const-string p0, "Disassociated because STA is transmitting outside the limits of its TXOPs"

    return-object p0

    .line 735
    :pswitch_5a
    const-string p0, "Disassociated because excessive number of frames need to be acknowledged, but are not acknowledged due to AP transmissions and/or poor channel conditions"

    return-object p0

    .line 733
    :pswitch_5d
    const-string p0, "Disassociated because QoS AP lacks sufficient bandwidth for this QoS STA"

    return-object p0

    .line 731
    :pswitch_60
    const-string p0, "Disassociated for unspecified, QoS-related reason"

    return-object p0

    .line 727
    :pswitch_63
    const-string p0, "TS deleted because QoS AP lacks sufficient bandwidth for this QoS STA due to a change in BSS service characteristics or operational mode (e.g., an HT BSS change from 40 MHz channel to 20 MHz channel)"

    return-object p0

    .line 725
    :pswitch_66
    const-string p0, "Requested service not authorized in this location"

    return-object p0

    .line 723
    :pswitch_69
    const-string p0, "Requested service rejected because of SSP cipher suite or AKM requirement"

    return-object p0

    .line 721
    :pswitch_6c
    const-string p0, "Disassociated because of lack of SSP roaming agreement"

    return-object p0

    .line 719
    :pswitch_6f
    const-string p0, "Disassociated because session terminated by SSP request"

    return-object p0

    .line 717
    :pswitch_72
    const-string p0, "TDLS direct-link teardown for unspecified reason"

    return-object p0

    .line 714
    :pswitch_75
    const-string p0, "TDLS direct-link teardown due to TDLS peer STA unreachable via the TDLS direct link"

    return-object p0

    .line 712
    :pswitch_78
    const-string p0, "Cipher suite rejected because of the security policy"

    return-object p0

    .line 710
    :pswitch_7b
    const-string p0, "IEEE 802.1X authentication failed"

    return-object p0

    .line 708
    :pswitch_7e
    const-string p0, "Invalid RSNE capabilities"

    return-object p0

    .line 706
    :pswitch_81
    const-string p0, "Unsupported RSNE version"

    return-object p0

    .line 704
    :pswitch_84
    const-string p0, "Invalid AKMP"

    return-object p0

    .line 702
    :pswitch_87
    const-string p0, "Invalid pairwise cipher"

    return-object p0

    .line 700
    :pswitch_8a
    const-string p0, "Invalid group cipher"

    return-object p0

    .line 697
    :pswitch_8d
    const-string p0, "Element in 4-way handshake different from (Re)Association Request/Probe Response/Beacon frame"

    return-object p0

    .line 695
    :pswitch_90
    const-string p0, "Group key handshake timeout"

    return-object p0

    .line 693
    :pswitch_93
    const-string p0, "4-way handshake timeout"

    return-object p0

    .line 691
    :pswitch_96
    const-string p0, "Message integrity code (MIC) failure"

    return-object p0

    .line 688
    :pswitch_99
    const-string p0, "Invalid element, i.e., an element defined in this standard for which the content does not meet the specifications in Clause 9"

    return-object p0

    .line 686
    :pswitch_9c
    const-string p0, "Disassociated due to BSS transition management"

    return-object p0

    .line 683
    :pswitch_9f
    const-string p0, "Disassociated because the information in the Supported Channels element is unacceptable"

    return-object p0

    .line 680
    :pswitch_a2
    const-string p0, "Disassociated because the information in the Power Capability element is unacceptable"

    return-object p0

    .line 678
    :pswitch_a5
    const-string p0, "STA requesting (re)association is not authenticated with responding STA"

    return-object p0

    .line 676
    :pswitch_a8
    const-string p0, "Disassociated because sending STA is leaving (or has left) BSS"

    return-object p0

    .line 674
    :pswitch_ab
    const-string p0, "Class 3 frame received from nonassociated STA"

    return-object p0

    .line 672
    :pswitch_ae
    const-string p0, "Class 2 frame received from nonauthenticated STA"

    return-object p0

    .line 670
    :pswitch_b1
    const-string p0, "Disassociated because AP is unable to handle all currently associated STAs"

    return-object p0

    .line 668
    :pswitch_b4
    const-string p0, "Disassociated due to inactivity"

    return-object p0

    .line 666
    :pswitch_b7
    const-string p0, "Deauthenticated because sending STA is leaving (or has left) IBSS or ESS"

    return-object p0

    .line 664
    :pswitch_ba
    const-string p0, "Previous authentication no longer valid"

    return-object p0

    .line 662
    :pswitch_bd
    const-string p0, "Unspecified reason"

    return-object p0

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_48
        :pswitch_48
        :pswitch_48
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private decodeIeee80211StatusCode(S)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_100

    .line 1015
    :pswitch_3
    const-string p0, "Reserved"

    return-object p0

    .line 1013
    :pswitch_6
    const-string p0, "Failed; exceeded MCCA track limit"

    return-object p0

    .line 1011
    :pswitch_9
    const-string p0, "Failed; exceeded MAF limit"

    return-object p0

    .line 1009
    :pswitch_c
    const-string p0, "Failed; reservation conflict"

    return-object p0

    .line 1002
    :pswitch_f
    const-string p0, "GAS query response outstanding"

    return-object p0

    .line 1000
    :pswitch_12
    const-string p0, "Refused; emergency services not supported"

    return-object p0

    .line 998
    :pswitch_15
    const-string p0, "Refused; AP out of memory"

    return-object p0

    .line 996
    :pswitch_18
    const-string p0, "Refused due to external reason"

    return-object p0

    .line 994
    :pswitch_1b
    const-string p0, "<unspecified>"

    return-object p0

    .line 983
    :pswitch_1e
    const-string p0, "Rejected with suggested BSS transition"

    return-object p0

    .line 981
    :pswitch_21
    const-string p0, "TCLAS resources exhausted"

    return-object p0

    .line 979
    :pswitch_24
    const-string p0, "Requested TCLAS not supported"

    return-object p0

    .line 977
    :pswitch_27
    const-string p0, "Transmission failure"

    return-object p0

    .line 975
    :pswitch_2a
    const-string p0, "Cannot find alternative TBTT"

    return-object p0

    .line 973
    :pswitch_2d
    const-string p0, "Auth rejected; offered group is not supported"

    return-object p0

    .line 971
    :pswitch_30
    const-string p0, "Auth rejected; anti-clogging token required"

    return-object p0

    .line 969
    :pswitch_33
    const-string p0, "Requested parameter unsupported with U-APSD coex"

    return-object p0

    .line 967
    :pswitch_36
    const-string p0, "Requested U-APSD coex mode unsupported"

    return-object p0

    .line 965
    :pswitch_39
    const-string p0, "U-APSD coexistence unsupported"

    return-object p0

    .line 963
    :pswitch_3c
    const-string p0, "Invalid RSNE contents"

    return-object p0

    .line 957
    :pswitch_3f
    const-string p0, "Authentication required"

    return-object p0

    .line 955
    :pswitch_42
    const-string p0, "Rejected for SSP permissions"

    return-object p0

    .line 951
    :pswitch_45
    const-string p0, "Advertisement server unreachable"

    return-object p0

    .line 949
    :pswitch_48
    const-string p0, "Home network does not support request"

    return-object p0

    .line 947
    :pswitch_4b
    const-string p0, "GAS response too large"

    return-object p0

    .line 945
    :pswitch_4e
    const-string p0, "GAS query timeout"

    return-object p0

    .line 943
    :pswitch_51
    const-string p0, "No query response from GAS server"

    return-object p0

    .line 941
    :pswitch_54
    const-string p0, "No outstanding GAS request"

    return-object p0

    .line 939
    :pswitch_57
    const-string p0, "GAS Advertisement not supported"

    return-object p0

    .line 937
    :pswitch_5a
    const-string p0, "TS cannot be honored; try another BSS"

    return-object p0

    .line 935
    :pswitch_5d
    const-string p0, "Requested TCLAS exceeds resources"

    return-object p0

    .line 933
    :pswitch_60
    const-string p0, "Unsupported TCLAS"

    return-object p0

    .line 931
    :pswitch_63
    const-string p0, "Invalid FTE"

    return-object p0

    .line 929
    :pswitch_66
    const-string p0, "Invalid MDE"

    return-object p0

    .line 927
    :pswitch_69
    const-string p0, "Invalid PMKID"

    return-object p0

    .line 925
    :pswitch_6c
    const-string p0, "Invalid fast transition action frame count"

    return-object p0

    .line 923
    :pswitch_6f
    const-string p0, "Association denied; listen interval too large"

    return-object p0

    .line 921
    :pswitch_72
    const-string p0, "Destination STA not configured for QoS"

    return-object p0

    .line 919
    :pswitch_75
    const-string p0, "Destination STA not in BSS"

    return-object p0

    .line 917
    :pswitch_78
    const-string p0, "Direct link rejected by policy"

    return-object p0

    .line 915
    :pswitch_7b
    const-string p0, "TS cannot be honored now; try again later"

    return-object p0

    .line 913
    :pswitch_7e
    const-string p0, "Cipher suite rejected by policy"

    return-object p0

    .line 911
    :pswitch_81
    const-string p0, "Invalid RSNE capabilities"

    return-object p0

    .line 909
    :pswitch_84
    const-string p0, "Unsupported RSNE version"

    return-object p0

    .line 907
    :pswitch_87
    const-string p0, "Invalid auth/key mgmt proto (AKMP)"

    return-object p0

    .line 905
    :pswitch_8a
    const-string p0, "Invalid pairwise cipher"

    return-object p0

    .line 903
    :pswitch_8d
    const-string p0, "Invalid group cipher"

    return-object p0

    .line 901
    :pswitch_90
    const-string p0, "Invalid element"

    return-object p0

    .line 899
    :pswitch_93
    const-string p0, "TS cannot be honored; changes suggested"

    return-object p0

    .line 897
    :pswitch_96
    const-string p0, "Invalid parameters"

    return-object p0

    .line 895
    :pswitch_99
    const-string p0, "Declined"

    return-object p0

    .line 891
    :pswitch_9c
    const-string p0, "Association denied; must support QoS"

    return-object p0

    .line 889
    :pswitch_9f
    const-string p0, "Association denied; poor channel"

    return-object p0

    .line 887
    :pswitch_a2
    const-string p0, "Association denied; insufficient bandwidth for QoS"

    return-object p0

    .line 885
    :pswitch_a5
    const-string p0, "Unspecified QoS failure"

    return-object p0

    .line 883
    :pswitch_a8
    const-string p0, "Robust management frame policy violation"

    return-object p0

    .line 881
    :pswitch_ab
    const-string p0, "Refused temporarily"

    return-object p0

    .line 879
    :pswitch_ae
    const-string p0, "Association denied; must support PCO transition time"

    return-object p0

    .line 877
    :pswitch_b1
    const-string p0, "R0 keyholder unreachable (802.11r)"

    return-object p0

    .line 875
    :pswitch_b4
    const-string p0, "Association denied; must support HT"

    return-object p0

    .line 873
    :pswitch_b7
    const-string p0, "Association denied; must support DSSS-OFDM"

    return-object p0

    .line 871
    :pswitch_ba
    const-string p0, "Association denied; must support short slot time"

    return-object p0

    .line 869
    :pswitch_bd
    const-string p0, "Association rejected; unacceptable supported channels"

    return-object p0

    .line 867
    :pswitch_c0
    const-string p0, "Association rejected; unacceptable power capability"

    return-object p0

    .line 865
    :pswitch_c3
    const-string p0, "Association rejected; must support spectrum management"

    return-object p0

    .line 863
    :pswitch_c6
    const-string p0, "Association denied; must support channel agility"

    return-object p0

    .line 861
    :pswitch_c9
    const-string p0, "Association denied; must support PBCC"

    return-object p0

    .line 859
    :pswitch_cc
    const-string p0, "Association denied; must support short preamble"

    return-object p0

    .line 857
    :pswitch_cf
    const-string p0, "Association denied; must support BSSBasicRateSet"

    return-object p0

    .line 855
    :pswitch_d2
    const-string p0, "Association denied; too many STAs"

    return-object p0

    .line 853
    :pswitch_d5
    const-string p0, "Authentication timeout"

    return-object p0

    .line 851
    :pswitch_d8
    const-string p0, "Authentication challenge failure"

    return-object p0

    .line 849
    :pswitch_db
    const-string p0, "Authentication sequence number of of sequence"

    return-object p0

    .line 847
    :pswitch_de
    const-string p0, "Unsupported authentication algorithm"

    return-object p0

    .line 845
    :pswitch_e1
    const-string p0, "Association denied for reasons outside standard"

    return-object p0

    .line 843
    :pswitch_e4
    const-string p0, "Reassociation denied; could not confirm association exists"

    return-object p0

    .line 841
    :pswitch_e7
    const-string p0, "Capabilities mismatch"

    return-object p0

    .line 836
    :pswitch_ea
    const-string p0, "Not in same BSS"

    return-object p0

    .line 834
    :pswitch_ed
    const-string p0, "Unacceptable lifetime"

    return-object p0

    .line 832
    :pswitch_f0
    const-string p0, "Security disabled"

    return-object p0

    .line 828
    :pswitch_f3
    const-string p0, "TDLS wakeup schedule rejected"

    return-object p0

    .line 826
    :pswitch_f6
    const-string p0, "TDLS wakeup schedule rejected; alternative provided"

    return-object p0

    .line 824
    :pswitch_f9
    const-string p0, "Unspecified failure"

    return-object p0

    .line 822
    :pswitch_fc
    const-string p0, "Success"

    return-object p0

    nop

    :pswitch_data_100
    .packed-switch 0x0
        :pswitch_fc
        :pswitch_f9
        :pswitch_f6
        :pswitch_f3
        :pswitch_3
        :pswitch_f0
        :pswitch_ed
        :pswitch_ea
        :pswitch_3
        :pswitch_3
        :pswitch_e7
        :pswitch_e4
        :pswitch_e1
        :pswitch_de
        :pswitch_db
        :pswitch_d8
        :pswitch_d5
        :pswitch_d2
        :pswitch_cf
        :pswitch_cc
        :pswitch_c9
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_3
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_3
        :pswitch_42
        :pswitch_3f
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_3
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static getUnsignedByte(Ljava/nio/ByteBuffer;)S
    .registers 1

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    int-to-short p0, p0

    return p0
.end method

.method private static getUnsignedShort(Ljava/nio/ByteBuffer;)I
    .registers 2

    .line 78
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method private parseArpPacket(Ljava/nio/ByteBuffer;)V
    .registers 4

    .line 323
    const-string v0, "ARP"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 324
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x6

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 326
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedShort(Ljava/nio/ByteBuffer;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2d

    const/4 v0, 0x2

    if-eq p1, v0, :cond_28

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Operation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 332
    :cond_28
    const-string p1, "Reply"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 329
    :cond_2d
    const-string p1, "Request"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void
.end method

.method private parseAssociationResponse(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 603
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 604
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    .line 606
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->decodeIeee80211StatusCode(S)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 605
    const-string v0, "%d: %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mResultString:Ljava/lang/String;

    return-void
.end method

.method private parseAuthenticationFrame(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 621
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    .line 622
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const/4 v2, 0x2

    if-eqz v0, :cond_1a

    const/4 v3, 0x1

    if-eq v0, v3, :cond_1a

    if-eq v0, v2, :cond_14

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1c

    goto :goto_34

    :cond_14
    if-eq v1, v2, :cond_1c

    const/4 v0, 0x4

    if-ne v1, v0, :cond_34

    goto :goto_1c

    :cond_1a
    if-ne v1, v2, :cond_34

    .line 644
    :cond_1c
    :goto_1c
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    .line 646
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->decodeIeee80211StatusCode(S)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 645
    const-string v0, "%d: %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mResultString:Ljava/lang/String;

    :cond_34
    :goto_34
    return-void
.end method

.method private parseDeauthenticationFrame(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 652
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    .line 653
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->decodeIeee80211ReasonCode(S)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%d: %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mResultString:Ljava/lang/String;

    return-void
.end method

.method private parseDhcpPacket(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 228
    const-string v0, "DHCP"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 229
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit16 v0, v0, 0xf0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 233
    :goto_d
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lez v0, :cond_56

    .line 234
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_d

    :cond_1a
    const/16 v1, 0xff

    if-ne v0, v1, :cond_1f

    goto :goto_56

    .line 241
    :cond_1f
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v1

    const/16 v2, 0x35

    if-eq v0, v2, :cond_30

    .line 251
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_d

    :cond_30
    const/4 v0, 0x1

    if-eq v1, v0, :cond_4c

    .line 245
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "DHCP option len: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " (expected |1|)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FrameParser"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 248
    :cond_4c
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result p1

    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->decodeDhcpMessageType(S)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    :cond_56
    :goto_56
    return-void
.end method

.method private parseDisassociationFrame(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 611
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    .line 612
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->decodeIeee80211ReasonCode(S)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%d: %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mResultString:Ljava/lang/String;

    return-void
.end method

.method private parseEapolPacket(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 430
    const-string v0, "EAPOL"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 431
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    const/4 v1, 0x1

    .line 432
    const-string v2, "FrameParser"

    if-lt v0, v1, :cond_c9

    const/4 v1, 0x2

    if-le v0, v1, :cond_12

    goto/16 :goto_c9

    .line 437
    :cond_12
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2b

    .line 439
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unrecognized EAPOL type "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 443
    :cond_2b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 444
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    if-eq v0, v1, :cond_4b

    .line 446
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unrecognized key descriptor "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 450
    :cond_4b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/lit8 v1, v0, 0x8

    if-nez v1, :cond_58

    .line 452
    const-string v1, "Group Key"

    iput-object v1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    goto :goto_5c

    .line 454
    :cond_58
    const-string v1, "Pairwise Key"

    iput-object v1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    :goto_5c
    and-int/lit16 v1, v0, 0x100

    if-nez v1, :cond_76

    .line 459
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " message 1/4"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    :cond_76
    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_90

    .line 464
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " message 3/4"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 468
    :cond_90
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x5a

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 471
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedShort(Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 475
    iget-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    if-lez p1, :cond_b5

    .line 473
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " message 2/4"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 475
    :cond_b5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " message 4/4"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 433
    :cond_c9
    :goto_c9
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unrecognized EAPOL version "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private parseEthernetFrame(Ljava/nio/ByteBuffer;)V
    .registers 4

    .line 89
    const-string v0, "Ethernet"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 90
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 91
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const/16 v1, -0x7923

    if-eq v0, v1, :cond_2e

    const/16 v1, -0x7772

    if-eq v0, v1, :cond_2a

    const/16 v1, 0x800

    if-eq v0, v1, :cond_26

    const/16 v1, 0x806

    if-eq v0, v1, :cond_22

    return-void

    .line 97
    :cond_22
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseArpPacket(Ljava/nio/ByteBuffer;)V

    return-void

    .line 94
    :cond_26
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseIpv4Packet(Ljava/nio/ByteBuffer;)V

    return-void

    .line 103
    :cond_2a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseEapolPacket(Ljava/nio/ByteBuffer;)V

    return-void

    .line 100
    :cond_2e
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseIpv6Packet(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private parseIcmpPacket(Ljava/nio/ByteBuffer;)V
    .registers 4

    .line 294
    const-string v0, "ICMP"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 295
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result p1

    if-eqz p1, :cond_34

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2f

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2a

    const/16 v0, 0x8

    if-eq p1, v0, :cond_25

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 307
    :cond_25
    const-string p1, "Echo Request"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 304
    :cond_2a
    const-string p1, "Redirect"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 301
    :cond_2f
    const-string p1, "Destination Unreachable"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 298
    :cond_34
    const-string p1, "Echo Reply"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void
.end method

.method private parseIcmpV6Packet(Ljava/nio/ByteBuffer;)V
    .registers 4

    .line 385
    const-string v0, "ICMPv6"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 386
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result p1

    const/16 v0, 0x80

    if-eq p1, v0, :cond_46

    const/16 v0, 0x81

    if-eq p1, v0, :cond_41

    const/16 v0, 0x8f

    if-eq p1, v0, :cond_3c

    packed-switch p1, :pswitch_data_4c

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 404
    :pswitch_28
    const-string p1, "Neighbor Advertisement"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 401
    :pswitch_2d
    const-string p1, "Neighbor Solicitation"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 398
    :pswitch_32
    const-string p1, "Router Advertisement"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 395
    :pswitch_37
    const-string p1, "Router Solicitation"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 407
    :cond_3c
    const-string p1, "MLDv2 report"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 392
    :cond_41
    const-string p1, "Echo Reply"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 389
    :cond_46
    const-string p1, "Echo Request"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    nop

    :pswitch_data_4c
    .packed-switch 0x85
        :pswitch_37
        :pswitch_32
        :pswitch_2d
        :pswitch_28
    .end packed-switch
.end method

.method private static parseIeee80211FrameCtrlSubtype(B)B
    .registers 1

    .line 0
    and-int/lit16 p0, p0, 0xf0

    shr-int/lit8 p0, p0, 0x4

    int-to-byte p0, p0

    return p0
.end method

.method private static parseIeee80211FrameCtrlType(B)B
    .registers 1

    .line 0
    and-int/lit8 p0, p0, 0xc

    shr-int/lit8 p0, p0, 0x2

    int-to-byte p0, p0

    return p0
.end method

.method private static parseIeee80211FrameCtrlVersion(B)B
    .registers 1

    .line 0
    and-int/lit8 p0, p0, 0x3

    int-to-byte p0, p0

    return p0
.end method

.method private parseIpv4Packet(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 127
    const-string v0, "IPv4"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 128
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 129
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit8 v1, v0, -0x10

    const/4 v2, 0x4

    shr-int/2addr v1, v2

    if-eq v1, v2, :cond_25

    .line 132
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "IPv4 header: Unrecognized protocol version "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FrameParser"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 136
    :cond_25
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 138
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v1

    .line 139
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/lit8 v3, v3, 0xa

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    and-int/lit8 v0, v0, 0xf

    mul-int/2addr v0, v2

    .line 143
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 144
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v0, 0x1

    if-eq v1, v0, :cond_5c

    const/4 v0, 0x6

    if-eq v1, v0, :cond_58

    const/16 v0, 0x11

    if-eq v1, v0, :cond_54

    return-void

    .line 154
    :cond_54
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseUdpPacket(Ljava/nio/ByteBuffer;)V

    return-void

    .line 151
    :cond_58
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseTcpPacket(Ljava/nio/ByteBuffer;)V

    return-void

    .line 148
    :cond_5c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseIcmpPacket(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private parseIpv6Packet(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 347
    const-string v0, "IPv6"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 348
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/high16 v1, -0x10000000

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1c

    const/4 v1, 0x6

    if-eq v0, v1, :cond_24

    .line 351
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "IPv6 header: invalid IP version "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FrameParser"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 354
    :cond_24
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 356
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    .line 357
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, 0x21

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :goto_3a
    if-nez v0, :cond_57

    .line 360
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 361
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    .line 362
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedByte(Ljava/nio/ByteBuffer;)S

    move-result v1

    add-int/lit8 v1, v1, 0x1

    mul-int/lit8 v1, v1, 0x8

    .line 363
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 364
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_3a

    :cond_57
    const/16 v1, 0x3a

    if-eq v0, v1, :cond_6c

    .line 371
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Option/Protocol "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 368
    :cond_6c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseIcmpV6Packet(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private parseManagementFrame(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 516
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 518
    const-string v0, "802.11 Mgmt"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 519
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 520
    invoke-static {v0}, Lcom/android/server/wifi/util/FrameParser;->parseIeee80211FrameCtrlVersion(B)B

    move-result v1

    .line 521
    const-string v2, "FrameParser"

    if-eqz v1, :cond_27

    .line 522
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unrecognized 802.11 version "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 526
    :cond_27
    invoke-static {v0}, Lcom/android/server/wifi/util/FrameParser;->parseIeee80211FrameCtrlType(B)B

    move-result v1

    if-eqz v1, :cond_3f

    .line 528
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unexpected frame type "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 532
    :cond_3f
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 534
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, 0x16

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    and-int/lit8 v1, v1, -0x80

    if-eqz v1, :cond_59

    .line 539
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 542
    :cond_59
    invoke-static {v0}, Lcom/android/server/wifi/util/FrameParser;->parseIeee80211FrameCtrlSubtype(B)B

    move-result v0

    packed-switch v0, :pswitch_data_c8

    .line 595
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected subtype "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 588
    :pswitch_71
    const-string p1, "Action No Ack"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 585
    :pswitch_76
    const-string p1, "Action"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 581
    :pswitch_7b
    const-string v0, "Deauthentication"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    .line 582
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseDeauthenticationFrame(Ljava/nio/ByteBuffer;)V

    return-void

    .line 577
    :pswitch_83
    const-string v0, "Authentication"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    .line 578
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseAuthenticationFrame(Ljava/nio/ByteBuffer;)V

    return-void

    .line 573
    :pswitch_8b
    const-string v0, "Disassociation"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    .line 574
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseDisassociationFrame(Ljava/nio/ByteBuffer;)V

    return-void

    .line 570
    :pswitch_93
    const-string p1, "ATIM"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 567
    :pswitch_98
    const-string p1, "Beacon"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 592
    :pswitch_9d
    const-string p1, "Reserved"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 564
    :pswitch_a2
    const-string p1, "Timing Advertisement"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 561
    :pswitch_a7
    const-string p1, "Probe Response"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 558
    :pswitch_ac
    const-string p1, "Probe Request"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 555
    :pswitch_b1
    const-string p1, "Reassociation Response"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 552
    :pswitch_b6
    const-string p1, "Reassociation Request"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 548
    :pswitch_bb
    const-string v0, "Association Response"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    .line 549
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseAssociationResponse(Ljava/nio/ByteBuffer;)V

    return-void

    .line 545
    :pswitch_c3
    const-string p1, "Association Request"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    :pswitch_data_c8
    .packed-switch 0x0
        :pswitch_c3
        :pswitch_bb
        :pswitch_b6
        :pswitch_b1
        :pswitch_ac
        :pswitch_a7
        :pswitch_a2
        :pswitch_9d
        :pswitch_98
        :pswitch_93
        :pswitch_8b
        :pswitch_83
        :pswitch_7b
        :pswitch_76
        :pswitch_71
        :pswitch_9d
    .end packed-switch
.end method

.method private parseTcpPacket(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 178
    const-string v0, "TCP"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 179
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 180
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedShort(Ljava/nio/ByteBuffer;)I

    move-result p1

    const/16 v0, 0x1bb

    if-ne p1, v0, :cond_1a

    .line 183
    const-string p1, "HTTPS"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    return-void

    .line 184
    :cond_1a
    sget-object v0, Lcom/android/server/wifi/util/FrameParser;->HTTP_PORTS:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 185
    const-string p1, "HTTP"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mTypeString:Ljava/lang/String;

    :cond_2a
    return-void
.end method

.method private parseUdpPacket(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 195
    const-string v0, "UDP"

    iput-object v0, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    .line 196
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedShort(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 197
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedShort(Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 198
    invoke-static {p1}, Lcom/android/server/wifi/util/FrameParser;->getUnsignedShort(Ljava/nio/ByteBuffer;)I

    .line 200
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v2, 0x43

    const/16 v3, 0x44

    if-ne v0, v3, :cond_20

    if-eq v1, v2, :cond_24

    :cond_20
    if-ne v0, v2, :cond_28

    if-ne v1, v3, :cond_28

    .line 203
    :cond_24
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/FrameParser;->parseDhcpPacket(Ljava/nio/ByteBuffer;)V

    return-void

    :cond_28
    const/16 p1, 0x7b

    if-eq v0, p1, :cond_30

    if-ne v1, p1, :cond_2f

    goto :goto_30

    :cond_2f
    return-void

    .line 207
    :cond_30
    :goto_30
    const-string p1, "NTP"

    iput-object p1, p0, Lcom/android/server/wifi/util/FrameParser;->mMostSpecificProtocolString:Ljava/lang/String;

    return-void
.end method
