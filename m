Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464431;
	b=ik/MTENvzAzVL12z+HpnNdrbZDsaIoYKFD/zPPEz8dBl/ZGwpOnWZOmYVNHP7V7Pco6m
	 huSZBfb9BjsoiENE7SrhcFALR10KM2tuDn8VH2F3tn9Coxq+k7tvkic5lJEC2+pTxmtfJ
	 43+gRV/1UXh4le1W8d8ywsemfmc+OaV8Ma7LX6zZ14dyNmrFQytL6Z9SfuiQnb5tEFnoD
	 WTj+5hYEDeUlcPoUIW5V842cB3u96+TK+NgOIYg5rj25cSHMf2SXBpSgeLr0L6NKOTlxg
	 xrpTxhvdprFBUcNMHDk9PLrAN1oqmvqCZm7MdU+nWxsXOPJRRz+gPV9jWyhfu9EsUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YAJQfmtb+z6r2TviTFNL/bEgaINbri92+g88yfJkvU=;
	b=K2JF0xhCM+LqgZYyo/BZ/uYTzlSyJtbKZgWA9IwingcjKMr53XxEnKWOcg5/hkdZ5Adf
	 oBq9ZsT4KVAFdKxb75ze+qjD3Skzk+YTnX0WjLduo5I+puAIxPEuQbCyoZuSsWqIMO/ch
	 Swe3xVFwHloChtL+4sU06QWqt113W10K3j+HR0Hr+WCV4j1fPN0zjUE78ZdhL4xWCcInj
	 g/Bun7hm10jMFx2kmigpEJSRHG2NLEbLXGPMOl/XTd4muPqpiyxmeZyTBlUVfJYSBPgBi
	 4GTxjn+/yarHapmi1B8UeeXv8ROLIhXqABlC+7HCE/g8Gp+qTZ5Lz6UuxxJzI5fhLZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HOu1bG6A;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1070A606A327
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1070A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HOu1bG6A
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so146401a12.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464429; x=1798069229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YAJQfmtb+z6r2TviTFNL/bEgaINbri92+g88yfJkvU=;
        b=HOu1bG6Ay3ALCWIh+w18QGu8bppUdXkqHgFRuUNJPfcv8YLfPE+pg2ME5arCsP2m2t
         Xm5o85Y4ecCDNIBexWrmrWn7/5scWl09EjFNW8gcrfrXgqbJRQvSPmRRKy4kbmChMcq4
         PttHefJp30i8ktEzln2oD2kdNt5Z60Atdb2CbjBuGUU76snllSMFQ23nOcDmj2JJApni
         0BsjXFyWzpFETyp2veNqi59GjzMrvOSPFokythV+1gHzWWv+C7Y8qsZn/QWYkwRgW31D
         6iavOGv4neciRNekX1lPKSl9DGVuIboV7gvo8ryaX5/eDHenbg8Iccy6imE/as1TVFt2
         BsPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464429; x=1798069229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YAJQfmtb+z6r2TviTFNL/bEgaINbri92+g88yfJkvU=;
        b=vHwzk9tjwdKZFARhpc9K6UcgHbNx2r+sdF794pwfHOX7YKmggKoAEWNI+BA5bGaMJa
         cMxc5qJJTL1S/0y7TICHwk4tmR0vIZ+0LJlgC7OMqpMaBnDrGsjzm0XN2tr2tmAXWzzj
         PrQGgTS82p7OrwN8iPaCLBPUtlGxZ8FxND83Eo8swSAcaWpYnh6PfRO2PVgELXYhjFap
         WrrnRVfu7cK5uhyfusFPfaoiQrbU/W48rrOXPAIqSsTU2CnnAonKnQTLr9tXBQ1TEzga
         agcO2nxNjqgXHI1yfIFI8C2F/htmsMXJsB41TaMlrbYsuZJqPbATqhF9GVA1NXZUwCu4
         S4Jw==
X-Forwarded-Encrypted: i=1; AL+hErEjZr9cTUiaw590hus4E/E0cv5P4+VN8bCW5KI9UYG8HiOt5Lr0ovpFgNvT2d2us0YNNF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGACH0Z4cQCSRTDGUBtkdkgDEWnCTMi+WWV0XLzSYWtmdp1eHkr
	qOyZiG/bFko3UIAIEoZZFhxI99PGj26T2TbZCaNuUNXDxf+8hT8dSa1jqdcrGQymqIA=
X-Gm-Gg: AZFdTZepVSYb/vc/+4gbHchQ1e0qed+zRa4LoIgI0xgBr5oDiVZuL9r8K4TM4/sFL49
	mDscLqgetlA8haVSOHcSX4B8+NkbsOq4mARo3rcc4ZOB869wYAg9xhyKCHC4/SpyAof9E7OEyEk
	E/K06EQ3PZtUo1Kgbui738aXGAbmPt3iG3Bk5EX8JwAdiNCQB8+l+BoGh5n1z5ngHby961G6UxH
	KZOFxjrBTgJ0n5jVaobPaYOYH0Kt0H/AcrinWusngnTt0m/ZK+1DtIYiebfjixWHzeSpysF+byL
	JOSf5dq/obxhPgj2iH6PpxJEMllMMvKCL+NM5o647jA6TCEhUw8EdIeXpiBVkSjK/s57+qi7jLQ
	3XZmeJZhHqFrc/dEjlg7gUSXznXSRepUqTIs2ppI4ZilBTai8WFGJsgL1aT7zduuemDDRTviFME
	7WTi7fxdqM+g3/WXgXh3DvB7NjvDAS0zHDjiloLLQAw9OanxmsTSxSLTtRRSmdi2f7zrWg0r39D
	3hQqGViihpOrIrp3zvbXs/rpdduWvx8O9ynqGgFABYAXXB/5vrdCWYs/3Ray4SsW/xCdlqGGONp
	5Zhd+3Z7QxzhR1w+h3dM2qqBqTbEZkKWSuvTanYQylyN50Cq2c1mO10YNVMISYQ8Rt4MaXi55E9
	Yiq2ZjayTzauTOQ==
X-Received: by 2002:a05:6402:c54b:b0:6bc:4863:5704 with SMTP id 4fb4d7f45d1cf-6cb35f326e2mr47441a12.31.1797464429493;
        Wed, 16 Dec 2026 15:40:29 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:28 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 4/4] selftests: net: veth: test native XDP with a kmalloced head
Date: Wed, 16 Dec 2026 23:40:08 +0000
Message-ID: <0bfdefbc8354c71d6ebe9b1d752215f5f1c29b22.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1797463846.git.tianyi@cloudflare.com>
References: <cover.1797463846.git.tianyi@cloudflare.com>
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

Check that native XDP on veth copies a locally generated skb for XDP_TX
but not for XDP_PASS.

The receiving veth takes pages from its page_pool only to copy an skb,
so the test counts copies with its rx_pp_alloc_fast and rx_pp_alloc_slow
stats. Without page_pool stats, both cases skip this check.

Add an XDP_PASS case. It pings the peer 5 times and checks that all
pings get a reply and that veth copies no skb. The case needs the
headroom that the tx_extra_headroom series reserves in skbs sent to a
veth with XDP. Without it, veth copies every skb for lack of headroom.
ARP packets get no such headroom, so the case uses static neighbours.

Extend the XDP_TX case to check that veth copies the frames that it
sends back.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 tools/testing/selftests/net/veth.sh | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index a7aa1a677916..94bb307c806f 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -300,6 +300,14 @@ chk_gro() {
 	fi
 }
 
+# veth takes pages from its page_pool only to copy an skb. Prints nothing
+# without page_pool stats.
+get_pp_allocs() {
+	ip netns exec $BASE$1 ethtool -S veth$1 | \
+		awk '/rx_pp_alloc_(fast|slow):/ {n++; s += $2}
+		     END {if (n) print s}'
+}
+
 __change_channels()
 {
 	local cur_cpu
@@ -482,6 +490,32 @@ ip netns exec $NS_DST ethtool -K veth$DST rx-udp-gro-forwarding on
 chk_gro "        - aggregation with TSO off" 1
 cleanup
 
+create_ns
+ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
+ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
+ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} section xdp
+# ARP packets get no XDP headroom and are copied, so use static neighbours
+mac=`ip netns exec $NS_DST cat /sys/class/net/veth$DST/address`
+ip -n $NS_SRC neigh replace $BM_NET_V4$DST lladdr $mac dev veth$SRC
+mac=`ip netns exec $NS_SRC cat /sys/class/net/veth$SRC/address`
+ip -n $NS_DST neigh replace $BM_NET_V4$SRC lladdr $mac dev veth$DST
+ip netns exec $NS_SRC ping -qc 5 -i 0.01 -W 1 $BM_NET_V4$DST >/dev/null
+rc=$?
+allocs=`get_pp_allocs $DST`
+printf "%-60s" "xdp_pass of locally generated packets"
+if [ $rc -ne 0 ]; then
+	echo " fail - ping did not get 5 replies"
+	ret=1
+elif [ -z "$allocs" ]; then
+	echo " skip - no page_pool stats"
+elif [ $allocs -ne 0 ]; then
+	echo " fail - $allocs copies, expected 0"
+	ret=1
+else
+	echo " ok "
+fi
+cleanup
+
 create_ns
 ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
 ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
@@ -495,6 +529,7 @@ tx=`ip netns exec $NS_DST ethtool -S veth$DST | \
     awk '/rx_queue_[0-9]+_xdp_tx:/ {s += $2} END {print s + 0}'`
 rx=`ip netns exec $NS_SRC ethtool -S veth$SRC | \
     awk '/rx_queue_[0-9]+_xdp_packets:/ {s += $2} END {print s + 0}'`
+allocs=`get_pp_allocs $DST`
 printf "%-60s" "xdp_tx to peer with gro on"
 if [ $tx -ne 5 ]; then
 	echo " fail - $tx frames sent back, expected 5"
@@ -502,6 +537,11 @@ if [ $tx -ne 5 ]; then
 elif [ $rx -ne 5 ]; then
 	echo " fail - $rx frames received by the peer NAPI, expected 5"
 	ret=1
+elif [ -z "$allocs" ]; then
+	echo " ok - copies not counted, no page_pool stats"
+elif [ $allocs -eq 0 ]; then
+	echo " fail - frames sent back without a copy"
+	ret=1
 else
 	echo " ok "
 fi
-- 
2.56.0

