Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497732;
	b=RiEWkK9kqwEd1SGjwr//FJMuU8y51lW0Crt9v11ef0EKfwLq8nN3P3udZXklF5EzU3o0
	 48IPwbj1aY5yHkRBnh30FOUBf95nZBN1Z681RJeCRAyE+P5eHkbNK/2fOY//OL3zF7VZU
	 flVsGdohYe41YOQkLocQxTNbhtieuJxYi7gzP2SuvrOyHu/tfP+XhdrSrl8lC5rbc2ixe
	 4uZtqQCwfT5jPjfpM2jPVedrDaz6G0IdLzLqx8+lTaMh8CI69okWBIcMpscG6spWeDLd5
	 /Mpk40SkWR+4e/zMyV5wmNxmReFJE+ilgaTigcID4nTK3shkuzHWtB7f0LTg3kZm/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497732;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=jMYtKcYua01LZuH0+0TzFr9bomnN2wsOXYU8DGN4CRI=;
	b=yzfmfAECSxAJ9C57SzEnY3kMEmARWjcqw5JaqUwPFDdHbwWoVgy8bYFHdiZzTfZGEp68
	 UTHhIbOzGrsYcowJ8ItVvTFA9/bHCTQ3EkV84WDL6hlUa+4rzJXe3CXj0L061zGMw+ges
	 0GX6Nl0qqkHXtII6/6v0PwJXkKqX/3TsFgBWulkBWi9jKMBt+BODell86UwfnRt6X9AR7
	 zzBnUvoEv1mc6P7EibOdrykW+3EIXTgnnK+RGwTxjJGFJKqpQo79x/fbYjkTW7PNC/9Ix
	 sFnqoJznHvkqAibML5uM2GTtA3NJLlYsVDKjGQuZxasoZEO+bZb6Nt8PDz+kIqNx1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=j87J9E6o;
	arc=none smtp.remote-ip=136.175.108.106
Received: from mail-108-mta106.mxroute.com (mail-108-mta106.mxroute.com [136.175.108.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEF4606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=j87J9E6o
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta106.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed161a5000b42b.01c
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:42:02 +0000
X-Zone-Loop: 0af634c6dbed0fbf86fed35779b0125516a92a47dcc5
Received: by filter007.mxroute.com (Postfix) id 4jyrtd6lcDzWZpZ;
	Mon, 28 Dec 2026 22:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=jMYtKcYua01LZuH0+0TzFr9bomnN2wsOXYU8DGN4CRI=; b=j87J9E
	6ozqFXqmm833REvXxqK5JxGNThs25iarDJO/0RfuK3brNAGT+yZ68lzFUMQtzikDUiw5GNlITlTbS
	h9loAfqqVEE6TfZg5LSsGUXXMc3t/8iV/Yaa8BflLhVT9NvGWAZCc48KPAToS8EpHPoMHmef6Rl5O
	3wtj9AkdyAQMAjLlvifFSapWBB6QYZzjou9G2usxFAy68DSngFa4fAmPRRCDRtRH1XytNZ1T0qvTz
	+Lm1ogHGeRtp6TCUb74f9fQgnXXmzq4Szsxvuvqf4UvnJ9eLDEOy0+ivJOPUNqhzIu/gwMkmq7Kz/
	uK9S77rAlv1hVZCz23HwbxQs1KXQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPi-00000005vJJ-2vKQ;
	Mon, 28 Dec 2026 23:41:58 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP program
Date: Mon, 28 Dec 2026 23:41:05 +0100
Message-ID: <20261228224107.3297441-3-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
XDP"), the program only turns off the sender's segmentation offload. Use
ethtool for that, and turn GRO on where the scripts need it.

With the program, the next patch would let GRO merge the tunnel packets
of udpgro_fwd.sh, as with tx-checksumming off. udpgro_frglist.sh would
receive nothing: its tc program needs checksum-neutral addresses, and the
script uses others.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 tools/testing/selftests/net/udpgro_frglist.sh | 11 ++---------
 tools/testing/selftests/net/udpgro_fwd.sh     |  4 ++--
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/net/udpgro_frglist.sh b/tools/testing/selftests/net/udpgro_frglist.sh
index 9a2cfec115..c2e1c46517 100755
--- a/tools/testing/selftests/net/udpgro_frglist.sh
+++ b/tools/testing/selftests/net/udpgro_frglist.sh
@@ -7,8 +7,6 @@ source lib.sh
 
 readonly PEER_NS="ns-peer-$(mktemp -u XXXXXX)"
 
-BPF_FILE="lib/xdp_dummy.bpf.o"
-
 cleanup() {
 	local -r jobs="$(jobs -p)"
 	local -r ns="$(ip netns list|grep $PEER_NS)"
@@ -37,10 +35,10 @@ run_one() {
 	ip -netns "${PEER_NS}" addr add dev veth1 192.168.1.1/24
 	ip -netns "${PEER_NS}" addr add dev veth1 2001:db8::1/64 nodad
 	ip -netns "${PEER_NS}" link set dev veth1 up
-	ip netns exec "${PEER_NS}" ethtool -K veth1 rx-gro-list on
+	ip netns exec "${PEER_NS}" ethtool -K veth1 gro on rx-gro-list on
+	ethtool -K veth0 tso off tx-udp-segmentation off
 
 
-	ip -n "${PEER_NS}" link set veth1 xdp object ${BPF_FILE} section xdp
 	tc -n "${PEER_NS}" qdisc add dev veth1 clsact
 	tc -n "${PEER_NS}" filter add dev veth1 ingress prio 4 protocol ipv6 bpf object-file nat6to4.bpf.o section schedcls/ingress6/nat_6  direct-action
 	tc -n "${PEER_NS}" filter add dev veth1 egress prio 4 protocol ip bpf object-file nat6to4.bpf.o section schedcls/egress4/snat4 direct-action
@@ -84,11 +82,6 @@ run_all() {
 	run_udp "${ipv6_args}"
 }
 
-if [ ! -f ${BPF_FILE} ]; then
-	echo "Missing ${BPF_FILE}. Run 'make' first"
-	exit -1
-fi
-
 if [ ! -f nat6to4.bpf.o ]; then
 	echo "Missing nat6to4 helper. Run 'make' first"
 	exit -1
diff --git a/tools/testing/selftests/net/udpgro_fwd.sh b/tools/testing/selftests/net/udpgro_fwd.sh
index 9b722c1e4b..bdd8ab24b1 100755
--- a/tools/testing/selftests/net/udpgro_fwd.sh
+++ b/tools/testing/selftests/net/udpgro_fwd.sh
@@ -3,7 +3,6 @@
 
 source lib.sh
 
-BPF_FILE="lib/xdp_dummy.bpf.o"
 readonly BASE="ns-$(mktemp -u XXXXXX)"
 readonly SRC=2
 readonly DST=1
@@ -53,7 +52,7 @@ create_ns() {
 		ip -n $BASE$ns addr add dev veth$ns $BM_NET_V4$ns/24
 		ip -n $BASE$ns addr add dev veth$ns $BM_NET_V6$ns/64 nodad
 	done
-	ip -n $NS_DST link set veth$DST xdp object ${BPF_FILE} section xdp 2>/dev/null
+	ip netns exec $NS_SRC ethtool -K veth$SRC tx-udp-segmentation off
 }
 
 create_vxlan_endpoint() {
@@ -270,6 +269,7 @@ for family in 4 6; do
 
 	create_ns
 	run_bench "UDP fwd perf" $BM_NET$DST
+	ip netns exec $NS_DST ethtool -K veth$DST generic-receive-offload on
 	ip netns exec $NS_DST ethtool -K veth$DST rx-udp-gro-forwarding on
 	run_bench "UDP GRO fwd perf" $BM_NET$DST
 	cleanup
-- 
2.53.0

