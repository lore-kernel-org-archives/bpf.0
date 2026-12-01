Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087778;
	b=UsaqqjlYQMGh3A+jE6qaoES7WGfai91naMRxpYy0DE/lM6p3/cK22b5jYynZrgAjHND7
	 FUT+3Zo2NWSER46y7os6vSh+cOyL9YBK9EVpPB8Pf02u11kwf8iXjS0Uq7SZ7MXHvnhWs
	 f/gbp8SES2iTtByoNQR3t4c7YHlnzoHvj1+hUUhw/pR2MCbnRzdrHZoNuiMdSqkh98rWX
	 YibYYVlSUaINb0WKAaqAZxBrWOLdzfd3cmwE8ShGQ7PPVRXnzhzGoVW6nVSRkV6zkjjYZ
	 7kNEp/UDthxdKw2rz8YmNCtia0IeW2UyjGTUeGcVjWltX1lHs87buGQrc3g+EfOPnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=tbezx+SOQqrs87Zbb1NotajRhlRfpR4Jbl4UABWAsdY=;
	b=R9+SSKdTmYL2X9hHVr+YwfcxVaF901696NaLlZGPCNtwjSFd+axU4U09qul9sAWvTPCg
	 TrhxQYvP2wizF7m/pZNNXSR5fCdEnBdM4jnzrCYULjiGdfa1Qpi4ubFgmy+tB34+SM3YC
	 z7X6HWHM3fO1VyPH3FYGT+zHnO7GtfKCtSmp5kzVCDP88ij7as7kYibRCmauys/zb6rox
	 LWFWnqOj+J1uNAAzyRIX4Ar+nJ8fnrRQ3pSAyptnxHa5LL4unCBJDe+jRotQrHZW+ksV1
	 AWfkGqJB48Q348MDI/ua6sA93lPCbcpCiQsTjoYHWuvMC4F0zHrkMKsJPdAESkSuQwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=GzZ14U3l;
	arc=none smtp.remote-ip=173.37.86.78
Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C7360A5BC4;
	Tue,  1 Dec 2026 01:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C7360A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=GzZ14U3l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=7613; q=dns/txt;
  s=iport01; t=1796087778; x=1797297378;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=tbezx+SOQqrs87Zbb1NotajRhlRfpR4Jbl4UABWAsdY=;
  b=GzZ14U3lH6IcDbnpRlrHu+lBb4bidIZ9u2Y9QSOwJTmxZnp1LhCsnD15
   G29EIx+LjxfR9ILSuNw8OnMucG/IKDMFkm9w9HNuvmxGZzr4j9VaZfDkI
   HsA7R8eznayvDd9BUyzvzz5UHr3mmFsUXkS6BOGkEhOL/tCHwfTYb+o7q
   sQmwGBiLTqBo7wKggSCMeRQXITdGgPWMAAqgzN0hEdnxq1s/gdkbo37V+
   VYGpQvb38f1gbkLX1l8qH3D3KdTHRw6CgI6rt8DR/AQbtgh+hARc8CyOv
   2ubJ530kkJr4+nsdjiZi2OVez2MlInJG9uaIHN3XCj7Kkn/NDk++q+az+
   w==;
X-CSE-ConnectionGUID: X0clZK42T92MsDwxl9Pqrw==
X-CSE-MsgGUID: EnIIr12ARrKGMGEcoHZkfg==
X-IPAS-Result: =?us-ascii?q?A0BXAACJHQ5r/5D/Ja1aHQEBAQEJARIBBQUBgX4GAQsBg?=
 =?us-ascii?q?laBVUNJhFePU4IhniyBfg8BAQEPUQQBAYUFAo4jAiY2Bw4BAgQDAgMBAQEBA?=
 =?us-ascii?q?QEBAQEBAQEKAQEFAQEBAgEHBYEOE4ZckBMCAQMjBFIQJQImAgJGEBmDAoJ1A?=
 =?us-ascii?q?7ocen8zgQGEftlLgWgBCxQBgQouAYVzgm4BgXGECYR+JxuBSUSBFYNqiB+Ca?=
 =?us-ascii?q?gSDHBKZJgk/gQIcA1ksAVUTDQoLBwVjgQUDNRIqFW4yHYEjOxcvWBsGBYEcg?=
 =?us-ascii?q?QcEE4ESgQNbgSsmXQEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoB?=
 =?us-ascii?q?hUhC24YDUgRLDcVGQQ9AW4HlDSDFwcBPD4JC0KBCTEXFRwZNJYpAUmMJ4E2a?=
 =?us-ascii?q?6ERhCuBaKAQATKXapMJmQipRoFvAzKBWTMaCBsVgyJTGQ+OLhbSOyYyPQIHA?=
 =?us-ascii?q?gcOAwuRai2BTwEB?=
IronPort-Data: A9a23:aqxuSKpjZMlqABgEz/IpMcIn4qleBmInZRIvgKrLsJaIsI4StFCzt
 garIBmGafmPYGT9LtBxaYS3o0tQsJSBmIBiGQNvpH80ESwW9+PIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYgDNNwJcaDpOtfva80s35pwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0tYvCmV81
 qBCFGFXSwuvmPKykYqiUPY506zPLOGzVG8ekmtrwTecCbMtRorOBv2Vo9RZxzw3wMtJGJ4yZ
 eJANmEpN0uGOUASfA5LVPrSn8/w7pX7WyZRtFOOpak3y2PS1wd2lrPqNbI5f/TXGJ0KwR/J+
 TquE2LRLxc7FcbGkxO/6FGDo8DiliTbaoEcG+jtnhJtqBjJroAJMzUaXEW2pNG1g1CzXtZYJ
 VBS/CcyxYAp+EKDQN74Xha4rWDCuxN0c9hXE+t85giW1qPe7gCVLmcBRz9FLtchsaceQDUh1
 1KL2d3oBzVrs7qKUnGc3raSsT62fyMSKAcqYCYLSxYepdrquoUolRXJZtdlDKOxyNbyHFnYz
 zmMrSU6r7QUgsMCza+87RbBji7EjpHSUiY26x/RU2bj6Rl2DKaoa5Gt4ErW8d5DIZyfQ13Hu
 2IL8+Ce5f8NJZKAjiqARKMKBr7Bz/aCKjjHqV1iBZ8s83Kq4XHLVYNN6jhWJ0pzNMsAPzjzb
 yf7ogNM7Z97P3awa6JzJYWrBKwCxK7sD9n6FfbZctZDfLB1aQmBuipuDWaI1mrglkkEi6wzO
 Z6HN82rCB4yA7xp5CS5Sv1b0rIxwC06g2TJSvjTyxWhzKrbZ3OPT7oBGEWBY/p/766epgjRt
 dFFOKOizxRZTf27YTLa9YAPIEsWBWY0CIqwqMFNcOOHZA18FwkJDfLNzb4/U5Jqkr4TlerS+
 Hy5HEhCxzLCaWbvMw6GbDVnLbjoR5s69S19Ni03NlHu0H8mCWqy0Joim1IMVeFP3IReITRcF
 pHpp+3o7ixzdwn6
IronPort-HdrOrdr: A9a23:IsKDMqr2ISsgUrc2xoiWo5IaV5oNeYIsimQD101hICG9vPbo8/
 xG+8576faUslgssR4b9OxoVJPrfZqYz+8W3WBzB9iftXfd2FdARbsKheDfKn/bak7DH4VmuZ
 uIHZIObeEYdWIK6vrS0U2fD8sqxsWB/eSDgOfTyGoocCRRApsQiTuQzm2gYzVLrM4sP+tBKK
 ah
X-Talos-CUID: =?us-ascii?q?9a23=3A6FbF+GndP1nakVGwFc37xOziyLzXOU2Fx3PiABP?=
 =?us-ascii?q?iNTczbaa5Vk+UqZt9idU7zg=3D=3D?=
X-Talos-MUID: 9a23:w0As3AWOtMayduXq/BLqpRB4bZ1B2b6NJ2UivJ4Bm/uHOyMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="550771970"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:17 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id A1515180004B1;
	Tue,  1 Dec 2026 01:16:15 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:35 -0800
Subject: [PATCH RFC net-next 11/12] selftests/xsk: exercise XDP detach with
 bound socket
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-11-3be5458c9118@cisco.com>
References: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
In-Reply-To: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Magnus Karlsson <magnus.karlsson@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-07.cisco.com

Check the detach return status and test traffic after XDP detach and
reattach while an XSK remains bound. Clean socket and UMEM owners on
second-step barrier failure.

Port the registration and documentation to the current net-next selftest
layout.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 tools/testing/selftests/net/lib/xsk/test_xsk.c   | 51 +++++++++++++++++++++++-
 tools/testing/selftests/net/lib/xsk/test_xsk.h   |  2 +
 tools/testing/selftests/net/lib/xsk/xsk.c        |  4 +-
 tools/testing/selftests/net/lib/xsk/xsk.h        |  2 +-
 tools/testing/selftests/net/lib/xsk/xskxceiver.c | 23 ++++++-----
 5 files changed, 67 insertions(+), 15 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index ca161511f1e5..edcaca946ac5 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -1728,7 +1728,11 @@ static int xsk_reattach_xdp(struct ifobject *ifobj, struct bpf_program *xdp_prog
 {
 	int err;
 
-	xsk_detach_xdp_program(ifobj->ifindex, mode_to_xdp_flags(ifobj->mode));
+	err = xsk_detach_xdp_program(ifobj->ifindex,
+				     mode_to_xdp_flags(ifobj->mode));
+	if (err)
+		return err;
+
 	err = xsk_attach_xdp_program(xdp_prog, ifobj->ifindex, mode_to_xdp_flags(mode));
 	if (err) {
 		ksft_print_msg("Error attaching XDP program\n");
@@ -1841,7 +1845,12 @@ static int __testapp_validate_traffic(struct test_spec *test, struct ifobject *i
 			test->use_barrier = false;
 			pthread_join(t0, NULL);
 			clean_sockets(test, ifobj1);
-			clean_umem(test, ifobj1, NULL);
+			if (test->current_step > 1) {
+				clean_sockets(test, ifobj2);
+				clean_umem(test, ifobj1, ifobj2);
+			} else {
+				clean_umem(test, ifobj1, NULL);
+			}
 			return TEST_FAILURE;
 		}
 	}
@@ -1975,6 +1984,44 @@ int testapp_xdp_prog_cleanup(struct test_spec *test)
 	return testapp_validate_traffic(test);
 }
 
+int testapp_xdp_prog_detach_xsk_bound(struct test_spec *test)
+{
+	struct ifobject *ifobj_rx = test->ifobj_rx;
+	int err;
+
+	test->total_steps = 2;
+	err = testapp_validate_traffic(test);
+	if (err) {
+		if (err == TEST_FAILURE)
+			test->fail = true;
+		return err;
+	}
+
+	err = xsk_detach_xdp_program(ifobj_rx->ifindex,
+				     mode_to_xdp_flags(ifobj_rx->mode));
+	if (err) {
+		ksft_print_msg("Error detaching XDP program while XSK is bound: %s\n",
+			       strerror(-err));
+		test->fail = true;
+		clean_sockets(test, test->ifobj_rx);
+		clean_sockets(test, test->ifobj_tx);
+		clean_umem(test, test->ifobj_rx, test->ifobj_tx);
+		return TEST_FAILURE;
+	}
+
+	ifobj_rx->xdp_prog = NULL;
+	err = testapp_validate_traffic(test);
+	if (err == TEST_FAILURE)
+		test->fail = true;
+	if (err && test->current_step < test->total_steps) {
+		clean_sockets(test, test->ifobj_rx);
+		clean_sockets(test, test->ifobj_tx);
+		clean_umem(test, test->ifobj_rx, test->ifobj_tx);
+	}
+
+	return err;
+}
+
 int testapp_headroom(struct test_spec *test)
 {
 	test->ifobj_rx->xsk->umem->frame_headroom = UMEM_HEADROOM_TEST_SIZE;
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 2506b0dcc6bf..12b9fc7e2933 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -266,6 +266,7 @@ int testapp_unaligned_inv_desc_mb(struct test_spec *test);
 int testapp_xdp_drop(struct test_spec *test);
 int testapp_xdp_metadata(struct test_spec *test);
 int testapp_xdp_metadata_mb(struct test_spec *test);
+int testapp_xdp_prog_detach_xsk_bound(struct test_spec *test);
 int testapp_xdp_prog_cleanup(struct test_spec *test);
 int testapp_xdp_shared_umem(struct test_spec *test);
 
@@ -297,6 +298,7 @@ static const struct test_spec tests[] = {
 	{.name = "TOO_MANY_FRAGS", .test_func = testapp_too_many_frags},
 	{.name = "XDP_ADJUST_TAIL_SHRINK", .test_func = testapp_adjust_tail_shrink},
 	{.name = "TX_QUEUE_CONSUMER", .test_func = testapp_tx_queue_consumer},
+	{.name = "XDP_PROG_DETACH_XSK_BOUND", .test_func = testapp_xdp_prog_detach_xsk_bound},
 	/* Flaky tests */
 	{.name = "XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF", .test_func = testapp_adjust_tail_shrink_mb},
 	{.name = "XDP_ADJUST_TAIL_GROW", .test_func = testapp_adjust_tail_grow},
diff --git a/tools/testing/selftests/net/lib/xsk/xsk.c b/tools/testing/selftests/net/lib/xsk/xsk.c
index 4e9d14f883ac..f16a233dd83d 100644
--- a/tools/testing/selftests/net/lib/xsk/xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/xsk.c
@@ -429,9 +429,9 @@ int xsk_attach_xdp_program(struct bpf_program *prog, int ifindex, u32 xdp_flags)
 	return bpf_xdp_attach(ifindex, prog_fd, xdp_flags, NULL);
 }
 
-void xsk_detach_xdp_program(int ifindex, u32 xdp_flags)
+int xsk_detach_xdp_program(int ifindex, u32 xdp_flags)
 {
-	bpf_xdp_detach(ifindex, xdp_flags, NULL);
+	return bpf_xdp_detach(ifindex, xdp_flags, NULL);
 }
 
 void xsk_clear_xskmap(struct bpf_map *map)
diff --git a/tools/testing/selftests/net/lib/xsk/xsk.h b/tools/testing/selftests/net/lib/xsk/xsk.h
index 3f1fea999763..6d3f40becbdb 100644
--- a/tools/testing/selftests/net/lib/xsk/xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/xsk.h
@@ -205,7 +205,7 @@ struct xsk_umem_config {
 };
 
 int xsk_attach_xdp_program(struct bpf_program *prog, int ifindex, u32 xdp_flags);
-void xsk_detach_xdp_program(int ifindex, u32 xdp_flags);
+int xsk_detach_xdp_program(int ifindex, u32 xdp_flags);
 int xsk_update_xskmap(struct bpf_map *map, struct xsk_socket *xsk, u32 index);
 void xsk_clear_xskmap(struct bpf_map *map);
 bool xsk_is_in_mode(u32 ifindex, int mode);
diff --git a/tools/testing/selftests/net/lib/xsk/xskxceiver.c b/tools/testing/selftests/net/lib/xsk/xskxceiver.c
index 0a63651434a5..af096119d6b2 100644
--- a/tools/testing/selftests/net/lib/xsk/xskxceiver.c
+++ b/tools/testing/selftests/net/lib/xsk/xskxceiver.c
@@ -41,18 +41,21 @@
  *            Reduce the size of the RX ring to a fraction of the fill ring size.
  *       iv.  fill queue empty
  *            Do not populate the fill queue and then try to receive pkts.
- *    f. bpf_link resource persistence
- *       Configure sockets at indexes 0 and 1, run a traffic on queue ids 0,
- *       then remove xsk sockets from queue 0 on both veth interfaces and
- *       finally run a traffic on queues ids 1
- *    g. unaligned mode
- *    h. tests for invalid and corner case Tx descriptors so that the correct ones
+ *    f. XDP program resource persistence
+ *       Configure two sockets per interface, run traffic on the first socket,
+ *       replace the XSKMAP entry with the second socket without reattaching the
+ *       program, then verify traffic again.
+ *    g. XDP program detach while an XSK is bound
+ *       Run traffic, detach and reattach the XDP program without closing the
+ *       socket, then verify traffic again.
+ *    h. unaligned mode
+ *    i. tests for invalid and corner case Tx descriptors so that the correct ones
  *       are discarded and let through, respectively.
- *    i. 2K frame size tests
- *    j. If multi-buffer is supported, send 9k packets divided into 3 frames
- *    k. If multi-buffer and huge pages are supported, send 9k packets in a single frame
+ *    j. 2K frame size tests
+ *    k. If multi-buffer is supported, send 9k packets divided into 3 frames
+ *    l. If multi-buffer and huge pages are supported, send 9k packets in a single frame
  *       using unaligned mode
- *    l. If multi-buffer is supported, try various nasty combinations of descriptors to
+ *    m. If multi-buffer is supported, try various nasty combinations of descriptors to
  *       check if they pass the validation or not
  *
  * Flow:

-- 
2.43.0

