Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651667;
	b=DIaLBrpFukL4mg10ytHI1iX7jpVYRoK1CQUU+S+5TqSf16RQ9zGeFSaiqfOdsmUJPzfz
	 fBXvhK+7zeGGYMnGeptNuiAtKHa54zmhw3zB3E2Y7d4ESY4h4enN6B64Ngi5VRoLOWP7B
	 OZxRcyICyWdEgmyqqixTeocw+XzdSKJFwIhY8xO0Q2bQ0hNg5VIfo3bklSUiWkJJ9/XFu
	 20M031O3C9R6jfiQxaxL0E0BDas1QpX1I+QYpA76axTJPeBomI0J054LjReKB8UwcUKGA
	 Xxzefc4fM7Pnm5Wc8lU6W6Y3fYENeSlWJfn57+1jCuB4dn4PdOvybfN9MErA+GM1V8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651667;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=Tn4PtVKa/ZCUBlI37fSlLvzz2pjfscllWJOBBueTS/g=;
	b=3UcYjWwcgvbE3wE6VOQzYq0YtzOD4+/snKsQH1dtOvJnuulKLHKk603FcE1G4ejuOgHt
	 qoletrcdyQKYB9MZfiWvXlSSxp2Oe7kD27qyKHskWJ2c2qFVsKA5/m47xE4fSMjzfjCS2
	 aGLPOHCqqPEr/QhB+4hPMxyJo5CrDCs12QaG960qmajMS8dIBzt8D1ghQs48FwlXaJ7L5
	 qPv9LML00ALysw9CuJt3pdU0ZjdiLbKrzvv59AcpuqpPZATLPkUkX9O7t91S9UV3GERXb
	 cTkdKNfi84KV/Y2/Tz+8apSa+BLNsJy2PppRDMb7JJA7zVh3sNl+LkwvyX1xnqT9hmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5Vvm37y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13F4606A326
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 13:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5Vvm37y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CE21F00A10;
	Mon,  7 Dec 2026 13:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651666;
	bh=Tn4PtVKa/ZCUBlI37fSlLvzz2pjfscllWJOBBueTS/g=;
	h=Date:From:To:Cc:Subject;
	b=P5Vvm37yh/HJM36pYBnQCdVjpFifZdKT0aShJlQJyQTj4Tnx3Im8SBrnsPqXAblvt
	 8am/I8NTNpKdFnxj8o9XlP0QLdamAior6DHqahnSr8Tlr9ldTDhRbbQC9W8lYMPdGb
	 KvuAMgYx7uQnHMRkwsRPvEN51vG2SAo31Wy2OAQ5xH5OGa0JdcXcdOO3i5aVWacPVv
	 nB4O7xrFPNtqKtzVNB6crFFu9qwPiE5gBG14J8k+9eiYNVXipm2f69aH5Db1jHrhrq
	 ZXkuT8uNfnZ8A0vD5rYwekVzvlCfVDmPo+vfTkRLwM9FRGiyX1fxiEyirEmqgC7UET
	 yTKARtcJnp2Xg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id DD127780068;
	Mon,  7 Dec 2026 08:54:25 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 08:54:25 -0500
X-ME-Sender: <xms:kboWazBfnFW_phNGZHBf43glhAP9NtOkeimhx8LusXhNyffIZEvsKA>
    <xme:kboWa0V76CyuKS8mqrkKcj2m8sdAGzxIhB_tpvR6SAYOnTpr4A8i2OjM1ReTC7b-k
    EpnersxFNj67V4gldat1VKYez_raiknyTyX0A-8QDbi3MGWuUn5uEY>
X-ME-Proxy-Cause: dmFkZTGfZpGmyoY9nR5fMxebTUWRDYTWRnVAiEESmtvaWEnrDcjCTgeY6OwLgSYJTYtq5s
    KX5R806qpqaExBhtCR/TYO01DRpbNTm2Ed01Pe6g4KtTFTHTo9HVTcW4k/EkkfU+DxB405
    drJLBsTVaUztW/V5itww/Uw8GxtALQND60OYZ5/RJNPdL5fmPRtkMHZvmwNm6vyGmfdEzB
    4L6hi8cUJdzwn8SI5D1sA+IH38TvMbQ4A8u9iiRpnOlhzSiXThv6nU1QStqmBJuxOw0sU1
    IpVEsL+zaU04b/1SAUf3IoRbkYZIy1Zu2YwbvP9HwkjGCzn69e+Ekshspp5dTiNeqk9TEx
    lJ0dpq2zVER13yNngHb2E1HPntcAdJHqWCOP+82nae5rs9xjmysc30NTb1shfwKZhSOq+3
    y1/AtgWl6WweM/KpIqMB5Qe27/yjSgOWbhpy8sCpGv/uvpGCKV4oIkIofGuBwiC7mNEM6K
    1VbwTFFpFbKfEp1TUTHXep6IHpBVffCMM7Uf4kQGDuKKl6AllsOxARQwEC6IFQGhxB/eYo
    BXtBOz12mt14WIBGwJP760uCDer247ytRv5f2uA5LcvH9+3g9K+xuFr3qVIIn8QE+9So0T
    B8VeOjnaZcJIk2Cg4ek+BhrkFlj2xCsf1ZsEixqCwUq3eJL8uwNG17mx1vGw
X-ME-Proxy: <xmx:kboWa6z1RQaZLjQNCvXLc29nwwgWK-qH4MUvy5vw2uV0Y2wUS2vvEA>
    <xmx:kboWa2vpfkQxgT2SFjYUlZdJ7m98s6k7DWpGyTEC5yvLqqhLMIpYIw>
    <xmx:kboWaxzIIf3mlhtXKchobn4MrCF3F-dqUYUUdPsX3OsshoqEfjVo0w>
    <xmx:kboWa-eyM_lRdKGw38JnhellCRZ7Zo9V2wYBgzoKneGDgh5gw-ohKQ>
    <xmx:kboWa_0uasTCXuOSMvUpnsJ3Bgt1rnOOM7_vaN12ZnzEiUuy3YwaHYTw>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A9A85F6008B; Mon,  7 Dec 2026 08:54:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A1NsFP0qC0OR
Date: Mon, 07 Dec 2026 08:54:05 -0500
From: "Chris Mason" <mason@kernel.org>
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org
Cc: eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261206235046.15950-1-mason@kernel.org>
Subject: [PATCH bpf] bpf: Restore transport_header from csum_start
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

bpf_skb_adjust_room() corrupts a GSO skb's transport_header if a program
removes TCP header bytes and adds them back.

bpf_skb_net_hdr_pop() moves transport_header past the removed bytes, but
bpf_skb_net_hdr_push() doesn't restore it:

    bpf_skb_adjust_room()         /* removes 8 bytes of the TCP header */
      bpf_skb_net_hdr_pop()       /* transport_header = TCP header + 8 */
    bpf_skb_adjust_room()         /* adds them back */
      bpf_skb_net_hdr_push()      /* doesn't change transport_header */
    skb_do_redirect()
      qdisc_pkt_len_segs_init()   /* SKB_DROP_REASON_SKB_BAD_GSO */

The fix used here is to set transport_header from csum_start for
CHECKSUM_PARTIAL GSO skbs, as validate_xmit_skb() does.

Fixes: a9d08fe60fa7 ("bpf: Move the transport header with the moved headers")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix for a low severity bug in my commit a9d08fe60fa7, on
top of bpf/master.  AI generated tests reproduce it, and CHECKSUM_PARTIAL
packets arrive with the patch.  7.3.7 has the bug too.

One side effect: after bpf_skb_adjust_room(), bpf_skb_change_tail() can't cut
forwarded GSO packets in front of their TCP header any more.  That only worked
for packets with an IPv6 extension header, or with an outer header that was
added without the encap flags.

 net/core/filter.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049cd..866b75dbeb389 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4029,6 +4029,14 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, skb, s32, len_diff,
 	if (!ret && !(flags & BPF_F_ADJ_ROOM_NO_CSUM_RESET))
 		__skb_reset_checksum_unnecessary(skb);
 
+	if (!ret && skb_is_gso(skb) && skb->ip_summed == CHECKSUM_PARTIAL &&
+	    !skb->encapsulation) {
+		int thoff = skb_checksum_start_offset(skb);
+
+		/* While the header is removed, csum_start is in front of off. */
+		skb_set_transport_header(skb, max_t(int, thoff, off));
+	}
+
 	bpf_compute_data_pointers(skb);
 	return ret;
 }

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
