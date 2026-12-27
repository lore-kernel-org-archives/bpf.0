Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361771;
	b=ZEm+GoxIag0nJ/mAyX982S+0YnrAEzUFQ/5aX36Oyizr0TLVwSTqLke8vgwMxI/u/HvZ
	 oNFXSP3V0q7Py0n7Ee9X4gWkdqvLqa/yLsbEwj2dE6pWWTxH0Uv+OfuhGAtA+0JOdk66O
	 YzXaZRnL1SE2Vl4DrO0r+I0ASlFbNVlHaqOwuDQC/hYnYn9MDWcD1jQKz9XwCgJdVHpqS
	 bBMyd/9bvJ2kiM47Vlrq0ZHFEwae/ThSa167AAwG4YzKPTnm/n4NXlPAsQ/T/goI/2pHN
	 TUN4HauCyqeo3SUS2DN0rQgQtBMOzoKtYaeF/g13dDtxP7FvIh92ofpn2efx7bJJc0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XjthOdC9hU61eQRmFJXMuj9fREC/SW01RhBhPgy5sp0=;
	b=UR0E0Qu6LFR7WO8TsCUwq/9XApa/inYXu09MUtwPopQgcwrNVo90FRBpevz6s/5zPwWG
	 mFLZtTQZ5mgYkupx/9tQ+nMiXq18HaVf7KrvGpFKjZqntoNCF0SJsLV9xO6S26P+gJ34l
	 Fs8lNeE3xd1OBbnynw8Qariuhj7FKhJ3mOt1xFL4VID6/AG5QcifmuUSk8jgxbEm+Tali
	 +8FQk/+BCF4dwzvjiDTl7ujglfvDFlWtD+nD2guufwqKgsn2KLA4Z19Jrzy2wlc7zOo94
	 beGADg4c0TXOpNcstUIrOXPNC3idg0nF0dRmbv2yp5xm8tnjchQKayJOIRwIFV1vR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwIedcgm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C67606A33C
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 08:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C67606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwIedcgm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso8232110eec.0
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 00:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798361769; x=1798966569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XjthOdC9hU61eQRmFJXMuj9fREC/SW01RhBhPgy5sp0=;
        b=mwIedcgmaBOSXTtNkd0Ktz+5OjXKyUZgIjgooesET84hXJyg3uCooNZk+m44Eg08ne
         oVmaTT7K5qiGPaYdTwXuLfV6oX/5ywzbf9UU7W/MjBySlp2vX1VsUyiH5767L3odOA8K
         WvA443rlmrNyo+1JD5QMALXKP+HvNzLVsb6FrrVy2qTCJR/BDLx9bpPPP9n0JtaIL1u0
         F2y3HV96j0d7tjGi8lXE1QDPicSCaJWD8RMpDDoIVc3SbfR02MnbZAkEV+3GZStphwO0
         KT3TboLVLfwkXkiBVW6gHs/EEYbOMGLWMd3HbbfvVw3WqMyvjFbiigiwm3MMWhre/AD8
         6NHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361769; x=1798966569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjthOdC9hU61eQRmFJXMuj9fREC/SW01RhBhPgy5sp0=;
        b=a6W85m3P8PnfosZ8nwwnZ7/8RtM35kWvNDi0hK6d9mvn7YlrKQWz+pcbr5nArhxlz5
         Kd3m76uAGPK0GnQUSzhZ+BKwLwuVZlIY+5MuxxVBW/Hwke/VVdwM9HqaOteLHg5rjOBn
         yfiyWrLPEZG7jpdU0CpVcBLmwhu4SSmxW7O8qP2ofo6SBPdnc6vbET5cYvtb2eoB8W5Z
         l27ZA54C7PQGo/gqAV6tjOAxKnMP5GVX528bJqBbeRbey1igE0TI78ialrDi1c5X6T/T
         hAVcL/pQHycOOJR0fKqLZT+6BfpyJCgvvqJpwR09BcIhLcZwurgUybaLcvJflIt4Ekt8
         d9aA==
X-Forwarded-Encrypted: i=1; AL+hErGGkP1r1k3L4zU+nQ84AncX99U1f1BH4YdiwigNrdF7D8sCqiDzagupee3dYZwZeIlTtZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcMGIOUJBKmf9iK5c2/5L/V6FPhv/OebL65MxEc8VF9tIlLFaC
	W9BJu9i6fhbT5U8Tv0REqgDMqTrR7QtxQ38LmMVEFg0OSgg6lAseEK0u
X-Gm-Gg: AZFdTZcJWYFs/wQnrIMCWOvfsk/uQ4MZ2k/n8tI0DEoDFehxxGiDlPq4hO34QEmeozU
	vhsEb8S3um0Uf26voUJmpp27y+cb4fXgMPix62bm2Bky6E2UxukMc1l40jUr1Wk/iHScLx+6/Lf
	apqTSB4/nA/Ai2ZUo8Cjv83rTfUSIEEOciHPrGlX8mTwGssF9tYKN2AeRV8CdqkKM6+Yt/xadPB
	EzxW2p3iVDm3uQQV1suQMH3CJ3boTyMeTQZxBmDMy9iVxmL2BXQiofrAyPCzKp7QVs4ZATfv1dM
	k6h/HSobgSpo5hvZu/zAJW75vSOuhZVG5ZobsFzPMsO5BSY7e4jN5W3K4NQg6jrGxc3f/vkrQCt
	Y+Hq6li/j0hOxdA2bGos9FqAhEkmWKM03TvLpPCBe26hpiN+FQAOsBIPp6UT8QjJ/x3zV+Dcjqt
	vRRQYUkBYqlAhShFNrWB2PZeSJ7S4K1185AS7TmTjVvJXts64PVqeHJWbyv51RR0socKmbdZ5Ce
	zdT35mDx1yLjhXzTQeZOf5k3EEW4jORMAVvQNWDDXV4ebOh9+IHkIzjPvMC3epkqFsucnKWmup4
	XHHvrPDN4OE+4XDbKP4A7HTK8FobX+YmYygX4knKW5mUw1NUMlGO/+h4T+xDOPR++QrSB35woNv
	BSbwz7nKfZBWt76CT83uM3ok=
X-Received: by 2002:a05:7301:578e:b0:38d:1ae4:389c with SMTP id 5a478bee46e88-38d1ae43db2mr15002572eec.29.1798361769208;
        Sun, 27 Dec 2026 00:56:09 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm26123984eec.14.2026.12.27.00.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:56:08 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	co+da31f7d6e2a04cbb@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] soreuseport: avoid reallocating skb->head in run_bpf_filter()
Date: Sun, 27 Dec 2026 00:55:47 -0800
Message-ID: <20261227085546.4102441-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

run_bpf_filter() only clones skb when skb_shared(skb) is true before
calling pskb_pull(skb, hdr_len). On an unshared, uncloned skb,
pskb_pull() can still call pskb_expand_head() and free skb->head when
hdr_len > skb_headlen(skb) with insufficient tailroom (or via
skb_might_realloc()), invalidating header pointers held across
reuseport_select_sock(). For example, ipt_do_table() caches ip_hdr(skb)
across matches; if xt_socket hits a SO_REUSEPORT cBPF listener on a
non-linear skb and rejects a wildcard match, the next rule reads the
freed skb->head:

  BUG: KASAN: slab-use-after-free in ipt_do_table (net/ipv4/netfilter/ip_tables.c:51 net/ipv4/netfilter/ip_tables.c:283)
  Read of size 4 at addr ffff8881047d3664 by task poc_xt_socket/131
  Call Trace:
   <IRQ>
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   ipt_do_table (net/ipv4/netfilter/ip_tables.c:51 net/ipv4/netfilter/ip_tables.c:283)
   nf_hook_slow (include/linux/netfilter.h:165 net/netfilter/core.c:633)
   ip_local_deliver (include/linux/netfilter.h:280 include/linux/netfilter.h:323 net/ipv4/ip_input.c:268)
   ip_sublist_rcv (net/ipv4/ip_input.c:634 net/ipv4/ip_input.c:686 net/ipv4/ip_input.c:694)
   ip_list_rcv (net/ipv4/ip_input.c:728)
   __netif_receive_skb_list_core (net/core/dev.c:6547 net/core/dev.c:6594)
   netif_receive_skb_list_internal (net/core/dev.c:6646 net/core/dev.c:6737)
   napi_complete_done (net/core/dev.c:7118)
   gro_cell_poll (net/core/gro_cells.c:80)
   __napi_poll (net/core/dev.c:8069)
   net_rx_action (net/core/dev.c:8132 net/core/dev.c:8289)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   <TASK>
   __local_bh_enable_ip (kernel/softirq.c:473)
   tun_get_user (drivers/net/tun.c:1634 drivers/net/tun.c:2116)
   tun_chr_write_iter (drivers/net/tun.c:2163)
   vfs_write (fs/read_write.c:580 fs/read_write.c:672)
   ksys_write (fs/read_write.c:724)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
   </TASK>

  Freed by task 131:
   kfree (mm/slub.c:7014)
   pskb_expand_head (net/core/skbuff.c:2491)
   __pskb_pull_tail (net/core/skbuff.c:3053)
   reuseport_select_sock (include/linux/skbuff.h:2889 net/core/sock_reuseport.c:526 net/core/sock_reuseport.c:611)
   inet_lhash2_lookup (net/ipv4/inet_hashtables.c:400 net/ipv4/inet_hashtables.c:428)
   __inet_lookup_listener (net/ipv4/inet_hashtables.c:497)
   nf_sk_lookup_slow_v4 (include/net/inet_hashtables.h:426 include/net/inet_hashtables.h:439 net/ipv4/netfilter/nf_socket_ipv4.c:74 net/ipv4/netfilter/nf_socket_ipv4.c:148)
   socket_match.isra.0 (net/netfilter/xt_socket.c:59)
   ipt_do_table (net/ipv4/netfilter/ip_tables.c:293)

Bound hdr_len to [0, skb->len], clone skb before pskb_pull() whenever
skb_shared(skb) or hdr_len > skb_headlen(skb), and use __skb_pull() /
__skb_push() on the unshared linear fast path so the caller's skb->head
is never reallocated. Prepared with AI coding assistant support and
verified in QEMU with KASAN and reuseport_bpf.

Fixes: 538950a1b752 ("soreuseport: setsockopt SO_ATTACH_REUSEPORT_[CE]BPF")
Cc: stable@vger.kernel.org
Reported-by: <co+da31f7d6e2a04cbb@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 net/core/sock_reuseport.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/net/core/sock_reuseport.c b/net/core/sock_reuseport.c
index 7fe23859d871..9f37c6e170ea 100644
--- a/net/core/sock_reuseport.c
+++ b/net/core/sock_reuseport.c
@@ -513,24 +513,33 @@ static struct sock *run_bpf_filter(struct sock_reuseport *reuse, u16 socks,
 				   int hdr_len)
 {
 	struct sk_buff *nskb = NULL;
+	unsigned int len = hdr_len;
 	u32 index;
 
-	if (skb_shared(skb)) {
+	if (unlikely(hdr_len < 0 || len > skb->len))
+		return NULL;
+
+	if (skb_shared(skb) || len > skb_headlen(skb)) {
 		nskb = skb_clone(skb, GFP_ATOMIC);
 		if (!nskb)
 			return NULL;
+
+		if (!pskb_pull(nskb, len)) {
+			kfree_skb(nskb);
+			return NULL;
+		}
 		skb = nskb;
+	} else {
+		/* temporarily advance data past protocol header */
+		__skb_pull(skb, len);
 	}
 
-	/* temporarily advance data past protocol header */
-	if (!pskb_pull(skb, hdr_len)) {
-		kfree_skb(nskb);
-		return NULL;
-	}
 	index = bpf_prog_run_save_cb(prog, skb);
-	__skb_push(skb, hdr_len);
 
-	consume_skb(nskb);
+	if (nskb)
+		consume_skb(nskb);
+	else
+		__skb_push(skb, len);
 
 	if (index >= socks)
 		return NULL;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

